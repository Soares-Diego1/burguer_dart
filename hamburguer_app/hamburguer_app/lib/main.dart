import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import 'screens/login_screen.dart';
import 'screens/cardapio_screen.dart';
import 'models/carrinho_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(

    ChangeNotifierProvider(
      create: (context) => CarrinhoProvider(),
      child: const HamburgueriaApp(),
    ),
  );
}

class HamburgueriaApp extends StatelessWidget {
  const HamburgueriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scire Burguer',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFE0B2),
      ),
      debugShowCheckedModeBanner: false,
      home: const RoteadorDeTelas(),
    );
  }
}

class RoteadorDeTelas extends StatelessWidget {
  const RoteadorDeTelas({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return const TelaCardapio();
        } else {
          return const TelaLogin();
        }
      },
    );
  }
}