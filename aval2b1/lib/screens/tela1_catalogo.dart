import 'package:flutter/material.dart';
import '../shared.dart';
import '../app_store.dart';
import '../models/produto.dart';

class Tela1Catalogo extends StatelessWidget {
  const Tela1Catalogo({super.key});
  static const double _appBarH = 56;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarCinza(onMenu: () => Navigator.pushNamed(context, '/menu')),
      body: Stack(
        children: [
          Positioned(
            left: 16,
            right: 16,
            top: 90 - _appBarH,
            bottom: 140,
            child: ValueListenableBuilder<List<Produto>>(
              valueListenable: AppStore.I.produtos,
              builder: (context, lista, _) {
                if (lista.isEmpty) {
                  return const Center(child: Text('Nenhum produto cadastrado'));
                }
                return GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.9,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemCount: lista.length,
                  itemBuilder: (context, i) => _CardProduto(p: lista[i]),
                );
              },
            ),
          ),

          Positioned(
            left: 82,
            top: 753 - _appBarH,
            child: BotaoCheio(
              largura: 237,
              altura: 47,
              cor: const Color(0xFFDCDCDC),
              texto: 'Finalizar',
              textoCor: Colors.black,
              onTap: () => Navigator.pushNamed(context, '/carrinho'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardProduto extends StatelessWidget {
  final Produto p;
  const _CardProduto({required this.p});

  @override
  Widget build(BuildContext context) {
    Widget foto(String url) {
      final u = url.trim();
      final isWeb = u.startsWith('http://') || u.startsWith('https://');
      if (isWeb) {
        return Image.network(
          u,
          fit: BoxFit.cover,
          loadingBuilder: (c, child, progress) {
            if (progress == null) return child;
            return const Center(child: CircularProgressIndicator(strokeWidth: 2));
          },
          errorBuilder: (c, error, stack) {
            return Image.asset('assets/images/iPhone-16-Teal-1.png', fit: BoxFit.cover);
          },
        );
      }
      return Image.asset(
        u.isEmpty ? 'assets/images/iPhone-16-Teal-1.png' : u,
        fit: BoxFit.cover,
      );
    }

    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/detalhe', arguments: p.id),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFFD9D9D9),
              borderRadius: BorderRadius.circular(9),
            ),
            clipBehavior: Clip.antiAlias,
            child: foto(p.imageUrl),
          ),
          const SizedBox(height: 8),
          Text(p.nome, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
