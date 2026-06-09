import 'package:flutter/material.dart';

class IniciarView extends StatelessWidget {
  const IniciarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: OutlinedButton(
          onPressed: () {
            //
            // Abrir tela Cadastrar
            //
            Navigator.pushNamed(context, 'cadastrar');

          },
          child: Text('entrar'),
        ),
      ),
    );
  }
}