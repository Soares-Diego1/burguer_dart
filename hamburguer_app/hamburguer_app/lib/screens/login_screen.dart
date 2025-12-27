import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hamburguer_app/screens/cadastro.dart';
import '../components/custom_inputs.dart';
import '../components/logo_scire.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {

  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();

  // Função de Login
  Future<void> logar() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _senhaController.text.trim(),
      );
    } on FirebaseAuthException catch (e) {
      String mensagemErro = 'Erro ao logar';
      if (e.code == 'user-not-found') mensagemErro = 'Usuário não encontrado';
      if (e.code == 'wrong-password') mensagemErro = 'Senha incorreta';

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
              const SizedBox(height: 50),
              const LogoScireBurguer(),
              const SizedBox(height: 60),


              CustomInput(hint: 'Email', controller: _emailController),
              CustomInput(hint: 'Senha', isPassword: true, controller: _senhaController),

              const SizedBox(height: 40),

              CustomButton(
                text: 'Acessar',
                onPressed: logar,
              ),

              const SizedBox(height: 30),

              const Text('Precisa de ajuda?', style: TextStyle(color: Colors.deepOrange)),
              const SizedBox(height: 20),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TelaCadastro()),
                  );
                },
                child: const Text(
                  'Criar uma conta',
                  style: TextStyle(
                    color: Colors.cyan,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}