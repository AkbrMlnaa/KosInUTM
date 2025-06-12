import 'package:cloud_firestore/cloud_firestore.dart';

class KosModel {
  final String id;
  final String nama;
  final int harga;
  final int jumlahKamar;
  final String deskripsi;
  final double latitude;
  final double longitude;
  final List<String> imageUrls;

  KosModel({
    required this.id,
    required this.nama,
    required this.harga,
    required this.jumlahKamar,
    required this.deskripsi,
    required this.latitude,
    required this.longitude,
    required this.imageUrls,
  });

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'harga': harga,
      'jumlahKamar': jumlahKamar,
      'deskripsi': deskripsi,
      'latitude': latitude,
      'longitude': longitude,
      'imageUrls': imageUrls,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory KosModel.fromMap(Map<String, dynamic> map, String id) {
    return KosModel(
      id: id,
      nama: map['nama'] ?? '',
      harga: map['harga'] ?? 0,
      jumlahKamar: map['jumlahKamar'] ?? 0,
      deskripsi: map['deskripsi'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
    );
  }
}
