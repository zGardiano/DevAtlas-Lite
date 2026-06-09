import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../models/skill.dart';
import '../../services/firestore_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  bool _ascending = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Pesquisa')),
      body: StreamBuilder<List<Skill>>(
        stream: FirestoreService.instance.skillsStream(uid),
        builder: (context, snapshot) {
          final items = snapshot.data ?? const <Skill>[];
          final query = _controller.text.trim().toLowerCase();
          final filtered = items.where((skill) {
            return skill.nome.toLowerCase().contains(query);
          }).toList()
            ..sort((a, b) => _ascending
                ? a.nome.toLowerCase().compareTo(b.nome.toLowerCase())
                : b.nome.toLowerCase().compareTo(a.nome.toLowerCase()));

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: 'Pesquisar habilidade por nome',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      onPressed: () => setState(() {}),
                      icon: const Icon(Icons.refresh),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ChoiceChip(
                      label: const Text('A-Z'),
                      selected: _ascending,
                      onSelected: (_) => setState(() => _ascending = true),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('Z-A'),
                      selected: !_ascending,
                      onSelected: (_) => setState(() => _ascending = false),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: snapshot.connectionState == ConnectionState.waiting
                      ? const Center(child: CircularProgressIndicator())
                      : filtered.isEmpty
                          ? const Center(child: Text('Nenhuma habilidade encontrada.'))
                            : ListView.separated(
                              itemCount: filtered.length,
                              separatorBuilder: (context, index) => const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final skill = filtered[index];
                                return Card(
                                  child: ListTile(
                                    title: Text(skill.nome),
                                    subtitle: Text('${skill.categoria} • ${skill.nivel}'),
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}