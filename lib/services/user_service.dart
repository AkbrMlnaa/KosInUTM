import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rbac_flutter/models/user_model.dart';

class UserService {
  final CollectionReference _userReference =
      FirebaseFirestore.instance.collection('users');

  Future<void> setUser(UserModel user) async {
    try {
      await _userReference.doc(user.id).set({
        'email': user.email,
        'name': user.name,
        'role': user.role,
        if (user.photoUrl != null) 'photoUrl': user.photoUrl,
      });
    } catch (e) {
      throw Exception('Failed to set user: $e');
    }
  }

  Future<UserModel> getUserById(String id) async {
    try {
      DocumentSnapshot snapshot = await _userReference.doc(id).get();
      final data = snapshot.data() as Map<String, dynamic>;

      return UserModel(
        id: id,
        email: data['email'] ?? '',
        name: data['name'] ?? '',
        role: data['role'] ?? 'user',
        photoUrl: data['photoUrl'],
      );
    } catch (e) {
      throw Exception('Failed to get user: $e');
    }
  }
}
