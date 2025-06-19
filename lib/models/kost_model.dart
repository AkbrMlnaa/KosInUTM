import 'package:cloud_firestore/cloud_firestore.dart';

class Kost {
  final String id;
  final String nama;
  final String deskripsi;
  final int harga;
  final List<String> imageUrls;
  final int jumlahKamar;
  final double latitude;
  final double longitude;
  final DateTime createdAt;
  final double rating;
  final String address;

  Kost({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.imageUrls,
    required this.jumlahKamar,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
    this.rating = 4.8,
    required this.address,
  });

  factory Kost.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Kost(
      id: doc.id,
      nama: data['nama'] ?? '',
      deskripsi: data['deskripsi'] ?? '',
      harga: data['harga'] ?? 0,
      imageUrls:
          data['imageUrls'] != null ? List<String>.from(data['imageUrls']) : [],
      jumlahKamar: data['jumlahKamar'] ?? 0,
      latitude: (data['latitude'] ?? 0).toDouble(),
      longitude: (data['longitude'] ?? 0).toDouble(),
      createdAt:
          data['createdAt'] != null
              ? (data['createdAt'] as Timestamp).toDate()
              : DateTime.now(),
      rating: 4.8,
      address: data["address"] ?? "Alamat tidak ada",
    );
  }
}
