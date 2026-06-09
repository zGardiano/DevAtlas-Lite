import 'package:cloud_firestore/cloud_firestore.dart';

class Goal {
  const Goal({
    required this.id,
    required this.uid,
    required this.titulo,
    required this.descricao,
    required this.prioridade,
    required this.status,
    required this.prazo,
    required this.dataCriacao,
  });

  final String id;
  final String uid;
  final String titulo;
  final String descricao;
  final String prioridade;
  final String status;
  final String prazo;
  final Timestamp dataCriacao;

  factory Goal.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return Goal(
      id: doc.id,
      uid: (data['uid'] ?? '') as String,
      titulo: (data['titulo'] ?? '') as String,
      descricao: (data['descricao'] ?? '') as String,
      prioridade: (data['prioridade'] ?? '') as String,
      status: (data['status'] ?? '') as String,
      prazo: (data['prazo'] ?? '') as String,
      dataCriacao: data['dataCriacao'] as Timestamp? ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'titulo': titulo,
      'descricao': descricao,
      'prioridade': prioridade,
      'status': status,
      'prazo': prazo,
      'dataCriacao': dataCriacao,
    };
  }
}