import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/kos_model.dart';

class KosService {
  final CollectionReference _kosRef = FirebaseFirestore.instance.collection('kos');

  Future<void> addKos(KosModel kos) async {
    await _kosRef.add(kos.toMap());
  }

  Future<List<KosModel>> fetchAllKos() async {
    final snapshot = await _kosRef.get();
    return snapshot.docs.map((doc) {
      return KosModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }).toList();
  }

  Future<void> deleteKos(String id) async {
    await _kosRef.doc(id).delete();
  }

  Future<void> updateKos(String id, KosModel kos) async {
    await _kosRef.doc(id).update(kos.toMap());
  }

  Future<KosModel?> getKosById(String id) async {
    final doc = await _kosRef.doc(id).get();
    if (doc.exists) {
      return KosModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }
}
