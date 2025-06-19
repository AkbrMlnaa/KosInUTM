import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rbac_flutter/models/upload_image_model.dart';

class ImageUploadFirestoreService {
  final CollectionReference _imagesCollection = FirebaseFirestore.instance
      .collection('uploadedImages');

  Future<void> addImage(UploadedImageModel image) async {
    try {
      await _imagesCollection.add(image.toFirestore());
    } catch (e) {
      throw Exception(
        'Gagal menambahkan data gambar ke Firestore: ${e.toString()}',
      );
    }
  }

  Stream<List<UploadedImageModel>> getImagesByUserId(String userId) {
    return _imagesCollection
        .where('userId', isEqualTo: userId)
        .orderBy('uploadedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => UploadedImageModel.fromFirestore(doc))
                  .toList(),
        );
  }
}
