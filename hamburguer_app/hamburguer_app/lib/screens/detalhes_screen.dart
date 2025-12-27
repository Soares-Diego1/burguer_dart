import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Import provider
import '../models/hamburguer.dart';
import '../models/carrinho_provider.dart'; // Import carrinho provider

class TelaDetalhes extends StatelessWidget {
  final Hamburguer hamburguer;
  const TelaDetalhes({super.key, required this.hamburguer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(hamburguer.nome),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    shape: BoxShape.circle
                ),
                child: Image.network(
                  hamburguer.imagemUrl,
                  height: 180,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.fastfood, size: 100, color: Colors.orange),
                ),
              ),
              const SizedBox(height: 30),

              Text(
                  hamburguer.nome,
                  style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange
                  )
              ),

              Text(
                  'R\$ ${hamburguer.preco.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 28,
                      color: Colors.green,
                      fontWeight: FontWeight.bold
                  )
              ),

              const SizedBox(height: 30),
              const Divider(),

              const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                      'Ingredientes:',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
                  )
              ),

              const SizedBox(height: 10),

              Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                      hamburguer.ingredientes,
                      style: const TextStyle(fontSize: 18, height: 1.5)
                  )
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {

                    // ADICIONA AO CARRINHO
                    context.read<CarrinhoProvider>().adicionar(hamburguer);

                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${hamburguer.nome} adicionado ao carrinho!'),
                          backgroundColor: Colors.green,
                          duration: const Duration(milliseconds: 1500),
                        )
                    );


                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text(
                      'ADICIONAR AO CARRINHO',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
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