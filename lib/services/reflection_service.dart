import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ReflectionService {
  ReflectionService._();
  static final instance = ReflectionService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// 🔓 Public, safe UID
  String get uid => FirebaseAuth.instance.currentUser!.uid;

  // =========================
  // 📜 REFLECTION HISTORY
  // =========================
  Stream<QuerySnapshot<Map<String, dynamic>>> getReflections() {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('reflections')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // =========================
  // 🧠 AI MEMORY SUMMARY
  // =========================
  Future<void> saveAiMemorySummary({
    required String summary,
  }) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('aiMemory')
        .doc('summary')
        .set({
      'summary': summary,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // =========================
  // 🧹 CLEAR AI MEMORY (5C)
  // =========================
  Future<void> clearAiMemory() async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('aiMemory')
        .doc('summary')
        .delete();
  }
}
