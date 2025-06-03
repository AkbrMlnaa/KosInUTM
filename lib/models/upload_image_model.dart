import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadedImageModel extends Equatable {
  final String id;
  final String description;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final String address;
  final String userId;
  final DateTime uploadedAt;

  const UploadedImageModel({
    required this.id,
    required this.description,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.userId,
    required this.uploadedAt,
  });

  factory UploadedImageModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UploadedImageModel(
      id: doc.id,
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      latitude: (data['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (data['longitude'] as num?)?.toDouble() ?? 0.0,
      address: data['address'] ?? 'Alamat Tidak Diketahui',
      userId: data['userId'] ?? '',
      uploadedAt: (data['uploadedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'description': description,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'userId': userId,
      'uploadedAt': Timestamp.fromDate(uploadedAt),
    };
  }

  @override
  List<Object?> get props => [
    id,
    description,
    imageUrl,
    latitude,
    longitude,
    address,
    userId,
    uploadedAt,
  ];
}
