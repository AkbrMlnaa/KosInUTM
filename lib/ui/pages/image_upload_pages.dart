import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/image_upload_cubit.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
import 'package:rbac_flutter/models/upload_image_model.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ImageUploadPage extends StatefulWidget {
  const ImageUploadPage({super.key});

  @override
  State<ImageUploadPage> createState() => _ImageUploadPageState();
}

class _ImageUploadPageState extends State<ImageUploadPage> {
  final TextEditingController _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  String? _getCurrentUserId() {
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthSuccess) {
      return authState.user.id;
    }
    return null;
  }

  void _showImagePickerForm() {
    context.read<ImageUploadCubit>().resetImage();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: SingleChildScrollView(
            child: BlocConsumer<ImageUploadCubit, ImageUploadState>(
              listener: (context, state) {
                if (state is ImageUploadSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: kGreenColor,
                      content: Text(state.message),
                    ),
                  );
                  _descriptionController.clear();
                  Navigator.pop(context);
                } else if (state is ImageUploadFailed) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: kRedColor,
                      content: Text(state.error),
                    ),
                  );
                }
              },
              builder: (context, state) {
                File? previewImage;
                if (state is ImageUploadFormReady) {
                  previewImage = state.imageFile;
                } else if (state is ImageUploadLoading) {
                  previewImage = context.read<ImageUploadCubit>().pickedImage;
                }

                return Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Upload Gambar & Data',
                        style: purpleTextStyle.copyWith(
                          fontSize: 18,
                          fontWeight: bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _descriptionController,
                        decoration: InputDecoration(
                          hintText: 'Deskripsi gambar',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Deskripsi tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      if (previewImage != null)
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: FileImage(previewImage),
                              fit: BoxFit.cover,
                            ),
                          ),
                          alignment: Alignment.center,
                          child:
                              (state is ImageUploadLoading)
                                  ? const CircularProgressIndicator()
                                  : null,
                        )
                      else if (state is ImageUploadLoading)
                        const Center(child: CircularProgressIndicator())
                      else
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey[200],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Belum ada gambar dipilih',
                            style: greyTextStyle.copyWith(fontSize: 16),
                          ),
                        ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed:
                                  state is ImageUploadLoading
                                      ? null
                                      : () =>
                                          context
                                              .read<ImageUploadCubit>()
                                              .pickImageFromGallery(),
                              child: const Text('Pilih dari Galeri'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed:
                                  state is ImageUploadLoading
                                      ? null
                                      : () =>
                                          context
                                              .read<ImageUploadCubit>()
                                              .takePicture(),
                              child: const Text('Ambil Gambar'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed:
                            state is ImageUploadLoading || previewImage == null
                                ? null
                                : () {
                                  if (_formKey.currentState!.validate()) {
                                    String? userId = _getCurrentUserId();
                                    if (userId != null) {
                                      context
                                          .read<ImageUploadCubit>()
                                          .uploadImageAndData(
                                            description:
                                                _descriptionController.text,
                                            currentUserId: userId,
                                          );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          backgroundColor: kRedColor,
                                          content: Text(
                                            "User ID tidak ditemukan. Mohon login.",
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          backgroundColor: kPrimaryColor,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          state is ImageUploadLoading
                              ? 'Mengupload...'
                              : 'Upload Data',
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    String? currentUserId = _getCurrentUserId();

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Galeri Gambar',
          style: purpleTextStyle.copyWith(fontWeight: bold),
        ),
        centerTitle: true,
        backgroundColor: kBackgroundColor,
      ),
      body:
          currentUserId == null
              ? Center(
                child: Text(
                  'Mohon login untuk melihat galeri gambar.',
                  style: greyTextStyle.copyWith(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              )
              : StreamBuilder<List<UploadedImageModel>>(
                stream: context.read<ImageUploadCubit>().getUploadedImages(
                  currentUserId,
                ),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Terjadi kesalahan: ${snapshot.error}',
                        style: redTextStyle,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Text(
                        'Belum ada gambar yang diupload.\nKlik tombol "+" untuk menambahkan.',
                        style: greyTextStyle.copyWith(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  List<UploadedImageModel> images = snapshot.data!;

                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.7,
                        ),
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                      final image = images[index];
                      return ImageCard(image: image);
                    },
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showImagePickerForm,
        backgroundColor: kPrimaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

class ImageCard extends StatefulWidget {
  final UploadedImageModel image;

  const ImageCard({super.key, required this.image});

  @override
  State<ImageCard> createState() => _ImageCardState();
}

class _ImageCardState extends State<ImageCard> {
  bool _isContain = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isContain = !_isContain;
              });
            },
            child: AspectRatio(
              aspectRatio: 1 / 1,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                child: CachedNetworkImage(
                  // UBAH MENJADI CachedNetworkImage
                  imageUrl: widget.image.imageUrl,
                  fit: _isContain ? BoxFit.contain : BoxFit.cover,
                  width: double.infinity,
                  placeholder:
                      (context, url) => Container(
                        // Placeholder saat memuat gambar
                        color: Colors.grey[200],
                        child: Center(
                          child: CircularProgressIndicator(
                            color: kPrimaryColor,
                          ),
                        ),
                      ),
                  errorWidget:
                      (context, url, error) => Container(
                        // Widget saat terjadi error
                        color: Colors.grey[200],
                        child: Center(
                          child: Icon(
                            Icons.broken_image,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.image.description,
                  style: blackTextStyle.copyWith(
                    fontSize: 14,
                    fontWeight: semiBold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Lokasi: ${widget.image.address}',
                  style: purpleTextStyle.copyWith(fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'Diupload pada: ${widget.image.uploadedAt.toLocal().toString().split('.')[0]}',
                  style: greyTextStyle.copyWith(fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
