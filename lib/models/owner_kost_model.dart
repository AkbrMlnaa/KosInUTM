import 'package:equatable/equatable.dart';

class OwnerKostModel extends Equatable {
  final int id;
  final String fullname;
  final String noTelp;
  final String nik;
  final String alamat;
  final String userId;
  final String status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const OwnerKostModel({
    required this.id,
    required this.fullname,
    required this.noTelp,
    required this.nik,
    required this.alamat,
    required this.userId,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  });

  factory OwnerKostModel.fromJson(Map<String, dynamic> json) {
    return OwnerKostModel(
      id: json['id'],
      fullname: json['fullname'],
      noTelp: json['noTelp'],
      nik: json['nik'],
      alamat: json['alamat'],
      userId: json['userId'],
      status: json['status'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullname': fullname,
      'noTelp': noTelp,
      'nik': nik,
      'alamat': alamat,
      'userId': userId,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    fullname,
    noTelp,
    nik,
    alamat,
    userId,
    status,
    createdAt,
    updatedAt,
  ];
}
