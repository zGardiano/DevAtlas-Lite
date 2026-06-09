import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../models/skill.dart';
import '../../services/firestore_service.dart';
import '../../widgets/feedback.dart';

class SkillFormScreen extends StatefulWidget {
  const SkillFormScreen({super.key, this.skill});

  final Skill? skill;

  @override
  State<SkillFormScreen> createState() => _SkillFormScreenState();
}

class _SkillFormScreenState extends State<SkillFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomeController;
  late final TextEditingController _categoriaController;
  late final TextEditingController _nivelController;
  late final TextEditingController _anosController;
  late final TextEditingController _descricaoController;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController(text: widget.skill?.nome ?? '');
    _categoriaController = TextEditingController(text: widget.skill?.categoria ?? '');
    _nivelController = TextEditingController(text: widget.skill?.nivel ?? '');
    _anosController = TextEditingController(
      text: widget.skill?.anosExperiencia.toString() ?? '',
    );
    _descricaoController = TextEditingController(text: widget.skill?.descricao ?? '');
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _categoriaController.dispose();
    _nivelController.dispose();
    _anosController.dispose();
    _descricaoController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      final user = FirebaseAuth.instance.currentUser!;
      final id = widget.skill?.id ?? FirebaseFirestore.instance.collection('habilidades').doc().id;
      final skill = Skill(
        id: id,
        uid: user.uid,
        nome: _nomeController.text.trim(),
        categoria: _categoriaController.text.trim(),
        nivel: _nivelController.text.trim(),
        anosExperiencia: int.tryParse(_anosController.text.trim()) ?? 0,
        descricao: _descricaoController.text.trim(),
        dataCriacao: widget.skill?.dataCriacao ?? Timestamp.now(),
      );

      await FirestoreService.instance.saveSkill(skill);
      if (!mounted) return;
      showAppSnackBar(context, 'Habilidade salva com sucesso.');
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      showAppSnackBar(context, e.toString(), error: true);
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.skill != null;

    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Editar Habilidade' : 'Cadastro de Habilidade')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(labelText: 'Nome'),
                validator: (value) => (value == null || value.isEmpty) ? 'Informe o nome' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoriaController,
                decoration: const InputDecoration(labelText: 'Categoria'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nivelController,
                decoration: const InputDecoration(labelText: 'Nível'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _anosController,
                decoration: const InputDecoration(labelText: 'Anos de experiência'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                maxLines: 4,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _loading ? null : _save,
                  child: _loading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(editing ? 'Atualizar' : 'Salvar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}