import 'package:flutter/foundation.dart';
import 'models/produto.dart';
import 'models/item_carrinho.dart';

class AppStore {
  AppStore._();
  static final AppStore I = AppStore._();

  final produtos = ValueNotifier<List<Produto>>([
    Produto(
      id: 'p1',
      nome: 'Iphone 16',
      preco: 16000.0,
      imageUrl: 'assets/images/iPhone-16-Teal-1.png',
      descricao: 'Smartphone topo de linha com câmera avançada.',
    ),
  ]);

  final carrinho = ValueNotifier<List<ItemCarrinho>>([]);
  final pagamentoSelecionado = ValueNotifier<String?>(null);

  void adicionarProduto(Produto p) {
    final novo = p.id.isEmpty ? p.copyWith(id: _novoId()) : p;
    final novaLista = List<Produto>.from(produtos.value)..add(novo);
    produtos.value = novaLista;
  }

  Produto? getProdutoById(String id) {
    try {
      return produtos.value.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  void adicionarAoCarrinho(Produto p) {
    final lista = List<ItemCarrinho>.from(carrinho.value);
    final idx = lista.indexWhere((e) => e.produto.id == p.id);
    if (idx >= 0) {
      final atual = lista[idx];
      lista[idx] = atual.copyWith(qtd: atual.qtd + 1);
    } else {
      lista.add(ItemCarrinho(produto: p, qtd: 1));
    }
    carrinho.value = lista;
  }

  void alterarQuantidade(String produtoId, int delta) {
    final lista = List<ItemCarrinho>.from(carrinho.value);
    final idx = lista.indexWhere((e) => e.produto.id == produtoId);
    if (idx < 0) return;
    final atual = lista[idx];
    final novaQtd = atual.qtd + delta;
    if (novaQtd <= 0) {
      lista.removeAt(idx);
    } else {
      lista[idx] = atual.copyWith(qtd: novaQtd);
    }
    carrinho.value = lista;
  }

  void removerDoCarrinho(String produtoId) {
    final lista = List<ItemCarrinho>.from(carrinho.value)
      ..removeWhere((e) => e.produto.id == produtoId);
    carrinho.value = lista;
  }

  double total() => carrinho.value.fold(0.0, (acc, e) => acc + e.subtotal);

  void limparCarrinho() {
    carrinho.value = [];
    pagamentoSelecionado.value = null;
  }

  void selecionarPagamento(String? metodo) {
    pagamentoSelecionado.value = metodo;
  }

  String _novoId() => 'id_${DateTime.now().microsecondsSinceEpoch}';
}
