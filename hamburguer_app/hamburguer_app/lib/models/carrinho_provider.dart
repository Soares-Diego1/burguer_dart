import 'package:flutter/material.dart';
import 'hamburguer.dart';

class CarrinhoProvider extends ChangeNotifier {

  final List<Hamburguer> _itens = [];


  List<Hamburguer> get itens => _itens;

  double get valorTotal {
    return _itens.fold(0, (total, atual) => total + atual.preco);
  }


  void adicionar(Hamburguer item) {
    _itens.add(item);
    notifyListeners();
  }


  void remover(Hamburguer item) {
    _itens.remove(item);
    notifyListeners();
  }


  void limparCarrinho() {
    _itens.clear();
    notifyListeners();
  }
}