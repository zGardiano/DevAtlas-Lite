import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../models/skill.dart';
import '../../services/firestore_service.dart';
import '../../widgets/feedback.dart';
import 'skill_form_screen.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Habilidades')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const SkillFormScreen()),
        ),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Skill>>(
        stream: FirestoreService.instance.skillsStream(uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data ?? const <Skill>[];
          if (items.isEmpty) {
            return const Center(child: Text('Nenhuma habilidade cadastrada.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final skill = items[index];
              return Card(
                child: ListTile(
                  title: Text(skill.nome),
                  subtitle: Text(
                    '${skill.categoria} • ${skill.nivel} • ${skill.anosExperiencia} ano(s)\n${skill.descricao}',
                  ),
                  isThreeLine: true,
                  trailing: Wrap(
                    spacing: 8,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => SkillFormScreen(skill: skill),
                          ),
                        ),
                        icon: const Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              title: const Text('Excluir habilidade'),
                              content: const Text('Deseja excluir esta habilidade?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(dialogContext, false),
                                  child: const Text('Cancelar'),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(dialogContext, true),
                                  child: const Text('Excluir'),
                                ),
                              ],
                            ),
                          );

                          if (confirmed == true) {
                            try {
                              await FirestoreService.instance.deleteSkill(skill.id);
                              if (context.mounted) {
                                showAppSnackBar(context, 'Habilidade excluída.');
                              }
                            } catch (e) {
                              if (context.mounted) {
                                showAppSnackBar(context, e.toString(), error: true);
                              }
                            }
                          }
                        },
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}