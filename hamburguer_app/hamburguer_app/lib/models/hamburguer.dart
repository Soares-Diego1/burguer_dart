class Hamburguer {
  final String nome;
  final String ingredientes;
  final double preco;
  final String imagemUrl;

  Hamburguer({
    required this.nome,
    required this.ingredientes,
    required this.preco,
    required this.imagemUrl,
  });
}

class HamburguerRepository {
  static List<Hamburguer> getCardapio() {
    return [
      Hamburguer(
        nome: 'X-Salada',
        ingredientes: 'Pão de hambúrguer, hambúrguer de carne, queijo, alface e tomate.',
        preco: 22.00,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Tudo',
        ingredientes: 'Carne, ovo, queijo, presunto, bacon e calabresa.',
        preco: 32.50,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Bacon',
        ingredientes: 'Pão de hambúrguer, hambúrguer de carne bovina, queijo e fatias de bacon.',
        preco: 26.90,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Egg',
        ingredientes: 'Pão, hambúrguer, queijo, ovo frito, alface e tomate.',
        preco: 24.00,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Calabresa',
        ingredientes: 'Pão de hambúrguer, linguiça calabresa, queijo, alface, tomate, milho e batata.',
        preco: 25.50,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Frango',
        ingredientes: 'Pão, filé de frango, mussarela, alface, tomate, batata palha e milho.',
        preco: 23.00,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Coração',
        ingredientes: 'Corações de galinha salteados, pão de xis, queijo, presunto e alface.',
        preco: 28.90,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Burguer',
        ingredientes: 'Pão, hambúrguer, presunto e queijo.',
        preco: 18.00,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Mexicano',
        ingredientes: 'Pão, hambúrguer, queijo, pimenta, milho, abacate e maionese.',
        preco: 29.90,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
      Hamburguer(
        nome: 'X-Da Casa',
        ingredientes: 'Argamassa, tijolo, tinta, areia, água, brita e palanque.',
        preco: 99.99,
        imagemUrl: 'Aqui você coloca o link da imagem do lanche que vc quiser (Assim está sem nada) Ex: https://linkdaimagem.png',
      ),
    ];
  }
}