import 'package:cloud_firestore/cloud_firestore.dart';

class Skill {
  const Skill({
    required this.id,
    required this.uid,
    required this.nome,
    required this.categoria,
    required this.nivel,
    required this.anosExperiencia,
    required this.descricao,
    required this.dataCriacao,
  });

  final String id;
  final String uid;
  final String nome;
  final String categoria;
  final String nivel;
  final int anosExperiencia;
  final String descricao;
  final Timestamp dataCriacao;

  factory Skill.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return Skill(
      id: doc.id,
      uid: (data['uid'] ?? '') as String,
      nome: (data['nome'] ?? '') as String,
      categoria: (data['categoria'] ?? '') as String,
      nivel: (data['nivel'] ?? '') as String,
      anosExperiencia: (data['anosExperiencia'] ?? 0) as int,
      descricao: (data['descricao'] ?? '') as String,
      dataCriacao: data['dataCriacao'] as Timestamp? ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'nome': nome,
      'categoria': categoria,
      'nivel': nivel,
      'anosExperiencia': anosExperiencia,
      'descricao': descricao,
      'dataCriacao': dataCriacao,
    };
  }
}