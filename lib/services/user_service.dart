import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rbac_flutter/models/user_model.dart';

class UserService {
  CollectionReference _userReference = FirebaseFirestore.instance.collection(
    'users',
  );

  Future<void> setUser(UserModel user) async {
    try {
      await _userReference.doc(user.id).set({
        'email': user.email,
        'name': user.name,
        'role': user.role,
      });
    } catch (e) {
      throw e;
    }
  }

  Future<UserModel> getUserById(String id) async {
    try {
      DocumentSnapshot snapshot = await _userReference.doc(id).get();

      return UserModel(
        id: id,
        email: snapshot['email'],
        name: snapshot['name'],
        role: snapshot['role'],
      );
    } catch (e) {
      throw e;
    }
  }
}
