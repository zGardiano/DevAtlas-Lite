import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../controller/cadastrar_controller.dart';

class CadastrarView extends StatefulWidget {
  const CadastrarView({super.key});

  @override
  State<CadastrarView> createState() => _CadastrarViewState();
}

class _CadastrarViewState extends State<CadastrarView> {
  final ctrl = GetIt.I.get<CadastrarController>();

  @override
  void initState() {
    super.initState();
    ctrl.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cadastrar'),
        //desabilitar botão voltar
        automaticallyImplyLeading: false,
      ),

      body: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            TextField(
              controller: ctrl.txtNome,
              style: TextStyle(fontSize: 32),
              decoration: InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: ctrl.txtEmail,
              style: TextStyle(fontSize: 32),
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            SwitchListTile(
              title: Text('Receber notificações:'),
              value: ctrl.aceito,
              onChanged: (value) {
                ctrl.atualizarAceito(value);
              },
            ),
            SizedBox(height: 40),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: Size(200,50)
              ),
              onPressed: () {
                //
                // Abrir tela Cadastrar
                //
                Navigator.pushNamed(context, 'exibir');
              },
              child: Text('cadastrar'),
            ),
          ],
        ),
      ),
    );
  }
}
