import 'package:equatable/equatable.dart';

class OwnerKostModel extends Equatable {
  final int id;
  final String fullname;
  final String noTelp;
  final String nik;
  final String alamat;
  final String userId;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  OwnerKostModel({
    required this.id,
    required this.fullname,
    required this.noTelp,
    required this.nik,
    required this.alamat,
    required this.userId,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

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

  factory OwnerKostModel.fromJson(Map<String, dynamic> json) {
    return OwnerKostModel(
      id: json['id'] as int,
      fullname: json['fullname'] as String,
      noTelp: json['noTelp'] as String,
      nik: json['nik'] as String,
      alamat: json['alamat'] as String,
      userId: json['userId'] as String,
      status: json['status'] as String,
      createdAt:
          json['createdAt'] != null
              ? DateTime.parse(json['createdAt'] as String)
              : null,
      updatedAt:
          json['updatedAt'] != null
              ? DateTime.parse(json['updatedAt'] as String)
              : null,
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
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}
