import 'package:flutter/material.dart';
import '../shared.dart';
import '../app_store.dart';

class Tela6Pagamento extends StatelessWidget {
  const Tela6Pagamento({super.key});
  static const double _appBarH = 56;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarCinza(onMenu: () => Navigator.pushNamed(context, '/menu')),
      body: Stack(
        children: [
          Positioned(
            left: 52, top: 105 - _appBarH,
            child: Container(
              width: 100, height: 100,
              decoration: BoxDecoration(color: const Color(0xFFD9D9D9), borderRadius: BorderRadius.circular(9)),
            ),
          ),
          Positioned(
            left: 228, top: 105 - _appBarH,
            child: Container(
              width: 100, height: 100,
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
          const Positioned(
            left: 99, top: 135 - _appBarH,
            child: SizedBox(
              width: 174, height: 20,
              child: Text('Pix', style: TextStyle(fontSize: 13, color: Colors.black)),
            ),
          ),
          Positioned(
            left: 88, top: 155 - _appBarH,
            child: SizedBox(
              width: 205, height: 207,
              child: Image.asset('assets/images/image.png', fit: BoxFit.cover),
            ),
          ),
          _PagamentoOptionPos(left: 77, top: 366 - _appBarH, texto: 'Cartão débito', cor: const Color(0xFF37FF00), valor: 'debito'),
          _PagamentoOptionPos(left: 77, top: 419 - _appBarH, texto: 'Cartão Crédito', cor: const Color(0xFF1E00FF), valor: 'credito'),
          _PagamentoOptionPos(left: 77, top: 472 - _appBarH, texto: 'Dinheiro', cor: const Color(0xFFF2FF00), valor: 'dinheiro'),
          Positioned(
            left: 77, top: 643 - _appBarH,
            child: BotaoCheio(
              largura: 222, altura: 37,
              cor: const Color(0xFF1F8F00), texto: 'Pagar', textoCor: Colors.white,
              onTap: () {
                if (AppStore.I.pagamentoSelecionado.value == null) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selecione um método de pagamento.')));
                  return;
                }
                Navigator.pushNamed(context, '/sucesso');
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PagamentoOptionPos extends StatelessWidget {
  final double left, top;
  final String texto, valor;
  final Color cor;
  const _PagamentoOptionPos({required this.left, required this.top, required this.texto, required this.cor, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left, top: top,
      child: ValueListenableBuilder<String?>(
        valueListenable: AppStore.I.pagamentoSelecionado,
        builder: (_, sel, __) {
          final isSel = sel == valor;
          final label = isSel ? '✓ $texto' : texto;
          return GestureDetector(
            onTap: () => AppStore.I.selecionarPagamento(valor),
            child: BotaoOutline(
              largura: 222, altura: 37,
              bordaCor: cor, texto: label, textoCor: cor,
              onTap: () => AppStore.I.selecionarPagamento(valor),
            ),
          );
        },
      ),
    );
  }
}
