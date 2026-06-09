import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/goal.dart';
import '../models/skill.dart';

class FirestoreService {
  FirestoreService._();

  static final FirestoreService instance = FirestoreService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Skill>> skillsStream(String uid) {
    return _firestore
        .collection('habilidades')
        .where('uid', isEqualTo: uid)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Skill.fromDoc).toList());
  }

  Stream<List<Goal>> goalsStream(String uid) {
    return _firestore
        .collection('objetivos')
        .where('uid', isEqualTo: uid)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Goal.fromDoc).toList());
  }

  Future<void> saveSkill(Skill skill) async {
    await _firestore.collection('habilidades').doc(skill.id).set(skill.toMap());
  }

  Future<void> deleteSkill(String id) {
    return _firestore.collection('habilidades').doc(id).delete();
  }

  Future<void> saveGoal(Goal goal) async {
    await _firestore.collection('objetivos').doc(goal.id).set(goal.toMap());
  }

  Future<void> deleteGoal(String id) {
    return _firestore.collection('objetivos').doc(id).delete();
  }
}