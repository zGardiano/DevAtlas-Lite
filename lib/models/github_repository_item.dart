class GithubRepositoryItem {
  const GithubRepositoryItem({
    required this.name,
    required this.language,
    required this.stars,
    required this.description,
  });

  final String name;
  final String language;
  final int stars;
  final String description;

  factory GithubRepositoryItem.fromMap(Map<String, dynamic> map) {
    return GithubRepositoryItem(
      name: (map['name'] ?? '') as String,
      language: (map['language'] ?? 'Não informado') as String,
      stars: (map['stargazers_count'] ?? 0) as int,
      description: (map['description'] ?? 'Sem descrição') as String,
    );
  }
}