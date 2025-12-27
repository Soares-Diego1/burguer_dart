import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/hamburguer.dart';
import 'detalhes_screen.dart';
import 'carrinho_screen.dart';

class TelaCardapio extends StatelessWidget {
  const TelaCardapio({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Hamburguer> listaHamburgueres = HamburguerRepository.getCardapio();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Scire Burguer'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            FirebaseAuth.instance.signOut();
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TelaCarrinho()),
          );
        },
        child: const Icon(Icons.shopping_cart, color: Colors.white),
      ),

      body: ListView.builder(
        itemCount: listaHamburgueres.length,
        padding: const EdgeInsets.all(8.0),
        itemBuilder: (context, index) {
          final burger = listaHamburgueres[index];
          return Card(
            elevation: 4,
            surfaceTintColor: Colors.white,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.network(
                  burger.imagemUrl,
                  width: 55,
                  height: 55,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.fastfood, size: 40, color: Colors.orange),
                ),
              ),
              title: Text(
                burger.nome,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  'R\$ ${burger.preco.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TelaDetalhes(hamburguer: burger)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}