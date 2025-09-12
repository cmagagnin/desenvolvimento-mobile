import 'produto.dart';

class ItemCarrinho {
  final Produto produto;
  final int qtd;
  ItemCarrinho({required this.produto, required this.qtd});
  double get subtotal => produto.preco * qtd;

  ItemCarrinho copyWith({Produto? produto, int? qtd}) {
    return ItemCarrinho(produto: produto ?? this.produto, qtd: qtd ?? this.qtd);
  }
}
