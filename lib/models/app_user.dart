class AppUser {
  const AppUser({
    required this.uid,
    required this.nome,
    required this.telefone,
    required this.idade,
    required this.email,
  });

  final String uid;
  final String nome;
  final String telefone;
  final int idade;
  final String email;

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'nome': nome,
      'telefone': telefone,
      'idade': idade,
      'email': email,
    };
  }
}