import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:rbac_flutter/models/kos_model.dart';
import 'package:rbac_flutter/services/kos_service.dart';
import '../widgets/custom_input.dart';
import '../../shared/theme.dart';

class AddKos extends StatefulWidget {
  const AddKos({super.key});

  @override
  State<AddKos> createState() => _AddKosWithMapState();
}

class _AddKosWithMapState extends State<AddKos> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _namaKosController = TextEditingController();
  final TextEditingController _hargaKosController = TextEditingController();
  final TextEditingController _jmlKamarKosController = TextEditingController();
  final TextEditingController _deskripsiKosController = TextEditingController();

  LatLng? currentPosition;
  LatLng? selectedLocation;
  final MapController _mapController = MapController();

  final List<File> _pickedImages = [];
  final ImagePicker _picker = ImagePicker();

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _pickImage(ImageSource source) async {
    if (_pickedImages.length >= 7) return;

    final pickedFile = await _picker.pickImage(source: source, imageQuality: 70);
    if (pickedFile != null) {
      setState(() {
        _pickedImages.add(File(pickedFile.path));
      });
    }
  }

  void _showPickImageDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Pilih sumber gambar"),
        actions: [
          TextButton.icon(
            icon: const Icon(Icons.camera_alt),
            label: const Text("Kamera"),
            onPressed: () {
              Navigator.pop(context);
              _pickImage(ImageSource.camera);
            },
          ),
          TextButton.icon(
            icon: const Icon(Icons.photo),
            label: const Text("Galeri"),
            onPressed: () {
              Navigator.pop(context);
              _pickImage(ImageSource.gallery);
            },
          ),
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lokasi tidak aktif, silakan aktifkan lokasi')),
      );
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Izin lokasi ditolak')),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Izin lokasi ditolak permanen')),
      );
      return;
    }

    final pos = await Geolocator.getCurrentPosition();

    setState(() {
      currentPosition = LatLng(pos.latitude, pos.longitude);
      selectedLocation = currentPosition;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _mapController.move(currentPosition!, 16);
    });
  }

  String? _notEmptyValidator(String? val, String field) {
    if (val == null || val.trim().isEmpty) {
      return '$field tidak boleh kosong';
    }
    return null;
  }

  bool _validateLocation() {
    if (selectedLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan pilih lokasi di peta')),
      );
      return false;
    }
    return true;
  }

  Future<String?> _uploadImageToCloudinary(File imageFile) async {
    final url = Uri.parse(
        'https://api.cloudinary.com/v1_1/namacloudmu/image/upload?upload_preset=upload_image');

    final request = http.MultipartRequest('POST', url)
      ..files.add(await http.MultipartFile.fromPath('file', imageFile.path));

    final response = await request.send();

    if (response.statusCode == 200) {
      final resStr = await response.stream.bytesToString();
      final resJson = json.decode(resStr);
      return resJson['secure_url'];
    } else {
      print('Upload gagal: ${response.statusCode}');
      return null;
    }
  }

  Future<void> _saveKosData() async {
  setState(() {
    _isSaving = true;
  });

  try {
    List<String> imageUrls = [];

    for (var imgFile in _pickedImages) {
      final url = await _uploadImageToCloudinary(imgFile);
      if (url != null) {
        imageUrls.add(url);
      } else {
        throw Exception('Gagal upload salah satu gambar');
      }
    }

    final kos = KosModel(
      id: '', // Akan digenerate otomatis oleh Firestore
      nama: _namaKosController.text.trim(),
      harga: int.parse(_hargaKosController.text.trim()),
      jumlahKamar: int.parse(_jmlKamarKosController.text.trim()),
      deskripsi: _deskripsiKosController.text.trim(),
      latitude: selectedLocation!.latitude,
      longitude: selectedLocation!.longitude,
      imageUrls: imageUrls,
    );

    await KosService().addKos(kos);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data Kos berhasil disimpan')),
    );
    Navigator.pop(context);
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Gagal menyimpan data: $e')),
    );
  } finally {
    setState(() {
      _isSaving = false;
    });
  }
}

  void _onSave() {
    final isValidForm = _formKey.currentState?.validate() ?? false;
    final isValidLocation = _validateLocation();

    if (isValidForm && isValidLocation && !_isSaving) {
      _saveKosData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah Kos', style: purpleTextStyle.copyWith(fontWeight: bold)),
        centerTitle: true,
      ),
      body: currentPosition == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomInput(
                          controller: _namaKosController,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          hint: 'Nama Kos',
                          validator: (val) => _notEmptyValidator(val, 'Nama Kos'),
                        ),
                        CustomInput(
                          controller: _hargaKosController,
                          textInputType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          hint: 'Harga per bulan',
                          validator: (val) => _notEmptyValidator(val, 'Harga'),
                        ),
                        CustomInput(
                          controller: _jmlKamarKosController,
                          textInputType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          hint: 'Jumlah Kamar',
                          validator: (val) => _notEmptyValidator(val, 'Jumlah Kamar'),
                        ),
                        CustomInput(
                          controller: _deskripsiKosController,
                          textInputType: TextInputType.multiline,
                          textInputAction: TextInputAction.newline,
                          hint: 'Deskripsi Kos\nContoh: Kasur : 2',
                          maxLine: 3,
                          validator: (val) => _notEmptyValidator(val, 'Deskripsi'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: const Text('Foto Kos (maks 7)', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 8),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _pickedImages.length < 7 ? _pickedImages.length + 1 : 7,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {
                      if (index == _pickedImages.length && _pickedImages.length < 7) {
                        return GestureDetector(
                          onTap: _showPickImageDialog,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.add_a_photo, size: 40, color: Colors.grey),
                          ),
                        );
                      } else {
                        final imgFile = _pickedImages[index];
                        return Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                imgFile,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 4,
                              right: 4,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _pickedImages.removeAt(index);
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.close, color: Colors.white, size: 20),
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                    },
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    height: 300,
                    child: FlutterMap(
                      mapController: _mapController,
                      options: MapOptions(
                        center: currentPosition,
                        zoom: 16,
                        onTap: (tapPos, point) {
                          setState(() {
                            selectedLocation = point;
                          });
                        },
                      ),
                      children: [
                        TileLayer(
                          urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                          subdomains: const ['a', 'b', 'c'],
                        ),
                        if (selectedLocation != null)
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: selectedLocation!,
                                width: 40,
                                height: 40,
                                child: const Icon(
                                  Icons.location_on,
                                  color: Colors.red,
                                  size: 40,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: _isSaving ? null : _onSave,
                    child: _isSaving
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Simpan'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
