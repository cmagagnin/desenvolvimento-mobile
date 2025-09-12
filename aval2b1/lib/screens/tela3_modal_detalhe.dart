import 'package:flutter/material.dart';
import '../shared.dart';
import '../app_store.dart';
import '../models/produto.dart';

class Tela3ModalDetalhe extends StatelessWidget {
  const Tela3ModalDetalhe({super.key});
  static const double _appBarH = 56;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final String? produtoId = args is String ? args : null;
    final Produto? produto = (produtoId != null)
        ? AppStore.I.getProdutoById(produtoId)
        : (AppStore.I.produtos.value.isNotEmpty ? AppStore.I.produtos.value.first : null);

    return Scaffold(
      appBar: appBarCinza(onMenu: () => Navigator.pushNamed(context, '/menu')),
      body: Stack(
        children: [
          Positioned(
            left: 52, top: 105 - _appBarH,
            child: Container(width: 100, height: 100,
              decoration: BoxDecoration(color: const Color(0xFFD9D9D9), borderRadius: BorderRadius.circular(9)),
            ),
          ),
          Positioned(
            left: 228, top: 105 - _appBarH,
            child: Container(width: 100, height: 100,
              decoration: BoxDecoration(color: const Color(0xFFD9D9D9), borderRadius: BorderRadius.circular(9)),
            ),
          ),
          Positioned(
            left: 57, top: 109 - _appBarH,
            child: SizedBox(width: 92, height: 92,
              child: Image.asset('assets/images/iPhone-16-Teal-1.png', fit: BoxFit.cover),
            ),
          ),
          const Positioned(
            left: 59, top: 205 - _appBarH,
            child: SizedBox(width: 100, height: 27,
              child: Text('Iphone 16', style: TextStyle(fontSize: 18, color: Colors.black)),
            ),
          ),

          Positioned.fill(child: Container(color: const Color(0x0D1B1B1B))),

          Positioned(
            left: 48, top: 105 - _appBarH,
            child: Container(
              width: 280, height: 604,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            ),
          ),

          Positioned(
            left: 68, top: 139 - _appBarH,
            child: SizedBox(
              width: 108, height: 108,
              child: _foto(produto?.imageUrl),
            ),
          ),

          Positioned(
            left: 180, top: 155 - _appBarH,
            child: SizedBox(
              width: 125, height: 56,
              child: Text(produto?.nome ?? 'Produto', style: const TextStyle(fontSize: 18)),
            ),
          ),

          Positioned(
            left: 68, top: 296 - _appBarH,
            child: SizedBox(
              width: 229, height: 267,
              child: Text(
                (produto?.descricao ?? '').isEmpty ? 'Sem descrição.' : produto!.descricao,
                style: const TextStyle(fontSize: 12, height: 15/12, color: Colors.black),
              ),
            ),
          ),

          Positioned(
            left: 113, top: 574 - _appBarH,
            child: SizedBox(
              width: 165, height: 34,
              child: Text('R\$ ${formatPtBr(produto?.preco ?? 0)}',
                  style: const TextStyle(fontSize: 20, height: 24/20, color: Colors.black)),
            ),
          ),

          Positioned(
            left: 77, top: 650 - _appBarH,
            child: BotaoCheio(
              largura: 99, altura: 33, cor: const Color(0xFF1F8F00),
              texto: 'Confirmar', textoCor: Colors.white,
              onTap: () {
                final p = produto;
                if (p != null) {
                  AppStore.I.adicionarAoCarrinho(p);
                  Navigator.pushNamed(context, '/carrinho');
                }
              },
            ),
          ),

          Positioned(
            left: 193, top: 650 - _appBarH,
            child: BotaoOutline(
              largura: 99, altura: 33, bordaCor: const Color(0xFFFF0000),
              texto: 'Cancelar', textoCor: const Color(0xFFFF0000),
              onTap: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _foto(String? url) {
    if (url == null || url.isEmpty) {
      return Image.asset('assets/images/iPhone-16-Teal-1.png', fit: BoxFit.cover);
    }
    if (url.startsWith('http')) {
      return Image.network(url, fit: BoxFit.cover, errorBuilder: (_, __, ___) {
        return Image.asset('assets/images/iPhone-16-Teal-1.png', fit: BoxFit.cover);
      });
    }
    return Image.asset(url, fit: BoxFit.cover);
  }
}
