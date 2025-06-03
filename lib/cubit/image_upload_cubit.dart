import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:rbac_flutter/models/upload_image_model.dart';
import 'package:rbac_flutter/services/cloudinary_service.dart';
import 'package:rbac_flutter/services/image_upload_firestore_service.dart';

part 'image_upload_state.dart';

class ImageUploadCubit extends Cubit<ImageUploadState> {
  ImageUploadCubit() : super(ImageUploadInitial());

  final ImagePicker _picker = ImagePicker();
  final CloudinaryService _cloudinaryService = CloudinaryService();
  final ImageUploadFirestoreService _firestoreService =
      ImageUploadFirestoreService();

  File? _pickedImage;

  File? get pickedImage => _pickedImage;

  void resetImage() {
    _pickedImage = null;
    emit(ImageUploadFormReady());
  }

  // Memilih gambar dari galeri
  Future<void> pickImageFromGallery() async {
    emit(ImageUploadLoading());
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        _pickedImage = File(image.path);
        emit(ImageUploadFormReady(imageFile: _pickedImage));
      } else {
        emit(ImageUploadFormReady());
        emit(ImageUploadFailed('Tidak ada gambar yang dipilih.'));
      }
    } catch (e) {
      emit(
        ImageUploadFailed('Gagal memilih gambar dari galeri: ${e.toString()}'),
      );
    }
  }

  Future<void> takePicture() async {
    emit(ImageUploadLoading());
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          emit(
            ImageUploadFailed(
              'Izin lokasi ditolak. Tidak dapat mengambil lokasi gambar.',
            ),
          );
          return;
        }
      }

      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        _pickedImage = File(image.path);

        final result = await ImageGallerySaverPlus.saveFile(image.path);

        emit(ImageUploadFormReady(imageFile: _pickedImage));
      } else {
        emit(ImageUploadFormReady());
        emit(ImageUploadFailed('Tidak ada gambar yang diambil.'));
      }
    } catch (e) {
      emit(ImageUploadFailed('Gagal mengambil gambar: ${e.toString()}'));
    }
  }

  Future<void> uploadImageAndData({
    required String description,
    required String currentUserId,
  }) async {
    emit(ImageUploadLoading());
    try {
      if (_pickedImage == null) {
        emit(ImageUploadFailed('Tidak ada gambar untuk diupload.'));
        return;
      }

      // Ambil Lokasi Saat Ini
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          emit(
            ImageUploadFailed(
              'Izin lokasi ditolak. Tidak dapat menyimpan lokasi gambar.',
            ),
          );
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // 2. Geocoding: Koordinat ke Alamat
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      String address = 'Alamat tidak diketahui';
      if (placemarks.isNotEmpty) {
        Placemark p = placemarks.first;
        address =
            "${p.street ?? ''}, ${p.subLocality ?? ''}, ${p.locality ?? ''}, ${p.administrativeArea ?? ''} ${p.postalCode ?? ''}, ${p.country ?? ''}";
        address =
            address
                .replaceAll(RegExp(r',\s*,|\s+,'), ', ')
                .trim(); // Bersihkan koma ganda
        if (address.startsWith(',')) address = address.substring(1).trim();
        if (address.endsWith(','))
          address = address.substring(0, address.length - 1).trim();
      }

      // Upload Gambar ke Cloudinary
      String imageUrl = await _cloudinaryService.uploadImage(_pickedImage!);

      // Simpan Data ke Firestore
      UploadedImageModel imageData = UploadedImageModel(
        id: '',
        description: description,
        imageUrl: imageUrl,
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
        userId: currentUserId,
        uploadedAt: DateTime.now(),
      );

      await _firestoreService.addImage(imageData);

      // Setelah sukses, reset picked image dan emit success state
      _pickedImage = null;
      emit(ImageUploadSuccess('Gambar dan data berhasil diupload!'));
      emit(ImageUploadInitial());
    } catch (e) {
      emit(
        ImageUploadFailed('Gagal mengupload gambar dan data: ${e.toString()}'),
      );
    }
  }

  Stream<List<UploadedImageModel>> getUploadedImages(String userId) {
    return _firestoreService.getImagesByUserId(userId);
  }
}
