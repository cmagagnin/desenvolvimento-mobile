import 'package:flutter/material.dart';
import '../shared.dart';
import '../app_store.dart';
import '../models/item_carrinho.dart';

class Tela5Carrinho extends StatelessWidget {
  const Tela5Carrinho({super.key});
  static const double _appBarH = 56;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarCinza(onMenu: () => Navigator.pushNamed(context, '/menu')),
      body: Stack(
        children: [
          Positioned(
            left: 16, right: 16, top: 90 - _appBarH, bottom: 180,
            child: ValueListenableBuilder<List<ItemCarrinho>>(
              valueListenable: AppStore.I.carrinho,
              builder: (_, itens, __) {
                if (itens.isEmpty) return const Center(child: Text('Seu carrinho está vazio'));
                return ListView.separated(
                  itemCount: itens.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _LinhaItem(item: itens[i]),
                );
              },
            ),
          ),

          Positioned(
            left: 15, top: 704 - _appBarH,
            child: SizedBox(
              width: 364, height: 42,
              child: Center(
                child: ValueListenableBuilder<List<ItemCarrinho>>(
                  valueListenable: AppStore.I.carrinho,
                  builder: (_, __, ___) {
                    final total = AppStore.I.total();
                    return Text('Total: R\$ ${formatPtBr(total)}',
                        textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, height: 22/18));
                  },
                ),
              ),
            ),
          ),

          Positioned(
            left: 89, top: 764 - _appBarH,
            child: BotaoCheio(
              largura: 99, altura: 33, cor: const Color(0xFF1F8F00),
              texto: 'Confirmar', textoCor: Colors.white,
              onTap: () {
                if (AppStore.I.carrinho.value.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Adicione itens ao carrinho.')));
                  return;
                }
                Navigator.pushNamed(context, '/pagamento');
              },
            ),
          ),

          Positioned(
            left: 205, top: 764 - _appBarH,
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
}

class _LinhaItem extends StatelessWidget {
  final ItemCarrinho item;
  const _LinhaItem({required this.item});

  @override
  Widget build(BuildContext context) {
    Widget foto(String url) {
      if (url.startsWith('http')) {
        return Image.network(url, fit: BoxFit.cover, errorBuilder: (c, e, s) {
          return Image.asset('assets/images/iPhone-16-Teal-1.png', fit: BoxFit.cover);
        });
      }
      return Image.asset(url, fit: BoxFit.cover);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 92, height: 92,
          decoration: BoxDecoration(color: const Color(0xFFD9D9D9), borderRadius: BorderRadius.circular(9)),
          clipBehavior: Clip.antiAlias,
          child: foto(item.produto.imageUrl),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.produto.nome, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              Text('R\$ ${formatPtBr(item.produto.preco)}', style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
        SizedBox(
          width: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => AppStore.I.alterarQuantidade(item.produto.id, -1),
                child: const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Text('-', style: TextStyle(fontSize: 18)),
                ),
              ),
              Text('${item.qtd}', style: const TextStyle(fontSize: 18)),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => AppStore.I.alterarQuantidade(item.produto.id, 1),
                child: const Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Text('+', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
