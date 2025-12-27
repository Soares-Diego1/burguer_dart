import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../components/custom_inputs.dart';
import '../components/logo_scire.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();

  Future<void> cadastrar() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _senhaController.text.trim(),
      );
      // Sucesso! Fecha a tela de cadastro.
      if (mounted) Navigator.pop(context);

    } on FirebaseAuthException catch (e) {
      String mensagemErro = 'Erro ao cadastrar';
      if (e.code == 'email-already-in-use') mensagemErro = 'Este email já está cadastrado';
      if (e.code == 'weak-password') mensagemErro = 'A senha é muito fraca (min 6 caracteres)';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensagemErro), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              const LogoScireBurguer(),
              const SizedBox(height: 40),

              const Text(
                'Para criar uma conta, precisamos dos seguintes dados:',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.deepOrange, fontSize: 16),
              ),
              const SizedBox(height: 20),

              CustomInput(hint: 'Email', controller: _emailController),
              CustomInput(hint: 'Senha', isPassword: true, controller: _senhaController),

              const SizedBox(height: 40),

              CustomButton(
                text: 'Criar a conta',
                onPressed: cadastrar,
              ),

              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Já tenho uma conta. ', style: TextStyle(color: Colors.deepOrange)),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Entrar',
                      style: TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}