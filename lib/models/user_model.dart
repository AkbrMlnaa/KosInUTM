import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String email;
  final String name;
  final String role;
  final String? photoUrl;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.role = "user",
    this.photoUrl,
  });

  @override
  List<Object?> get props => [id, email, name, role, photoUrl];
}
