import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../../widgets/feedback.dart';
import '../explore/explore_screen.dart';
import '../goals/goals_screen.dart';
import '../search/search_screen.dart';
import '../skills/skills_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _goTo(BuildContext context, Widget page) {
    Navigator.of(context).pop();
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('DevAtlas Lite'),
        actions: [
          IconButton(
            onPressed: () async {
              await AuthService.instance.signOut();
              if (context.mounted) {
                showAppSnackBar(context, 'Logout realizado com sucesso.');
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              const ListTile(
                title: Text('Menu principal'),
                subtitle: Text('Navegação rápida do aplicativo'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.code),
                title: const Text('Habilidades'),
                onTap: () => _goTo(context, const SkillsScreen()),
              ),
              ListTile(
                leading: const Icon(Icons.flag),
                title: const Text('Objetivos'),
                onTap: () => _goTo(context, const GoalsScreen()),
              ),
              ListTile(
                leading: const Icon(Icons.search),
                title: const Text('Pesquisa'),
                onTap: () => _goTo(context, const SearchScreen()),
              ),
              ListTile(
                leading: const Icon(Icons.travel_explore),
                title: const Text('Explorar Tecnologias'),
                onTap: () => _goTo(context, const ExploreScreen()),
              ),
              const Spacer(),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () async {
                  Navigator.of(context).pop();
                  await AuthService.instance.signOut();
                  if (context.mounted) {
                    showAppSnackBar(context, 'Logout realizado com sucesso.');
                  }
                },
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                  stream: FirebaseFirestore.instance
                      .collection('usuarios')
                      .doc(user?.uid)
                      .snapshots(),
                  builder: (context, snapshot) {
                    final data = snapshot.data?.data() ?? <String, dynamic>{};
                    final nome = (data['nome'] ?? user?.email ?? 'Usuário') as String;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bem-vindo, $nome',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text('Gerencie suas habilidades, objetivos e estudos em um só lugar.'),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: MediaQuery.of(context).size.width > 700 ? 2 : 1,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 2.8,
                children: [
                  _ActionCard(
                    icon: Icons.code,
                    title: 'Habilidades',
                    subtitle: 'CRUD completo de habilidades técnicas',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SkillsScreen()),
                    ),
                  ),
                  _ActionCard(
                    icon: Icons.flag,
                    title: 'Objetivos',
                    subtitle: 'Liste e acompanhe seus objetivos de aprendizado',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const GoalsScreen()),
                    ),
                  ),
                  _ActionCard(
                    icon: Icons.search,
                    title: 'Pesquisa',
                    subtitle: 'Pesquise suas habilidades por nome',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SearchScreen()),
                    ),
                  ),
                  _ActionCard(
                    icon: Icons.travel_explore,
                    title: 'Explorar Tecnologias',
                    subtitle: 'Consulte repositórios do GitHub por tecnologia',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ExploreScreen()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                child: Icon(icon),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(subtitle),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}