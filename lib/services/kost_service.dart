import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rbac_flutter/models/kost_model.dart';

class KostService {
  final CollectionReference _kostRef = FirebaseFirestore.instance.collection(
    'kos',
  );

  Future<List<Kost>> fetchKosts() async {
    try {
      QuerySnapshot snapshot = await _kostRef.get();
      return snapshot.docs.map((doc) => Kost.fromDocument(doc)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
