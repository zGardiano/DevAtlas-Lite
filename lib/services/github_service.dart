import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/github_repository_item.dart';

class GithubService {
  Future<List<GithubRepositoryItem>> searchRepositories(String term) async {
    final query = Uri.encodeQueryComponent(term.trim());
    final uri = Uri.parse('https://api.github.com/search/repositories?q=$query');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Falha ao consultar a API do GitHub.');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final items = (body['items'] as List<dynamic>? ?? const <dynamic>[])
        .cast<Map<String, dynamic>>();

    return items.map(GithubRepositoryItem.fromMap).toList();
  }
}