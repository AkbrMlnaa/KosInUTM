part of 'image_upload_cubit.dart';

sealed class ImageUploadState extends Equatable {
  const ImageUploadState();

  @override
  List<Object?> get props => [];
}

final class ImageUploadInitial extends ImageUploadState {}

class ImageUploadLoading extends ImageUploadState {}

// State saat form siap, bisa menampilkan preview gambar
class ImageUploadFormReady extends ImageUploadState {
  final File? imageFile;

  const ImageUploadFormReady({this.imageFile});

  @override
  List<Object?> get props => [imageFile];
}

class ImageUploadSuccess extends ImageUploadState {
  final String message;

  const ImageUploadSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class ImageUploadFailed extends ImageUploadState {
  final String error;

  const ImageUploadFailed(this.error);

  @override
  List<Object> get props => [error];
}
