import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../models/goal.dart';
import '../../services/firestore_service.dart';
import '../../widgets/feedback.dart';

class GoalFormScreen extends StatefulWidget {
  const GoalFormScreen({super.key, this.goal});

  final Goal? goal;

  @override
  State<GoalFormScreen> createState() => _GoalFormScreenState();
}

class _GoalFormScreenState extends State<GoalFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _tituloController;
  late final TextEditingController _descricaoController;
  late final TextEditingController _prioridadeController;
  late final TextEditingController _statusController;
  late final TextEditingController _prazoController;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _tituloController = TextEditingController(text: widget.goal?.titulo ?? '');
    _descricaoController = TextEditingController(text: widget.goal?.descricao ?? '');
    _prioridadeController = TextEditingController(text: widget.goal?.prioridade ?? '');
    _statusController = TextEditingController(text: widget.goal?.status ?? '');
    _prazoController = TextEditingController(text: widget.goal?.prazo ?? '');
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    _prioridadeController.dispose();
    _statusController.dispose();
    _prazoController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      final user = FirebaseAuth.instance.currentUser!;
      final id = widget.goal?.id ?? FirebaseFirestore.instance.collection('objetivos').doc().id;
      final goal = Goal(
        id: id,
        uid: user.uid,
        titulo: _tituloController.text.trim(),
        descricao: _descricaoController.text.trim(),
        prioridade: _prioridadeController.text.trim(),
        status: _statusController.text.trim(),
        prazo: _prazoController.text.trim(),
        dataCriacao: widget.goal?.dataCriacao ?? Timestamp.now(),
      );

      await FirestoreService.instance.saveGoal(goal);
      if (!mounted) return;
      showAppSnackBar(context, 'Objetivo salvo com sucesso.');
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
    final editing = widget.goal != null;

    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Editar Objetivo' : 'Cadastro de Objetivo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (value) => (value == null || value.isEmpty) ? 'Informe o título' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _prioridadeController,
                decoration: const InputDecoration(labelText: 'Prioridade'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _statusController,
                decoration: const InputDecoration(labelText: 'Status'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _prazoController,
                decoration: const InputDecoration(labelText: 'Prazo'),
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