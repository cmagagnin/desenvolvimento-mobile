import 'package:flutter/material.dart';

PreferredSizeWidget appBarCinza({VoidCallback? onMenu}) {
  return AppBar(
    toolbarHeight: 56,
    backgroundColor: const Color(0xFFD9D9D9),
    elevation: 0,
    leadingWidth: 56,
    leading: Padding(
      padding: const EdgeInsets.only(left: 12, top: 6, bottom: 6),
      child: InkWell(
        onTap: onMenu,
        borderRadius: BorderRadius.circular(6),
        child: Center(
          child: Image.asset(
            'assets/images/menu.png',
            width: 44,
            height: 44,
            fit: BoxFit.contain,
          ),
        ),
      ),
    ),
  );
}

String formatPtBr(double valor) {
  final fixed = valor.toStringAsFixed(2);
  final parts = fixed.split('.');
  var inteiro = parts[0];
  final dec = parts[1];
  final rgx = RegExp(r'(\d+)(\d{3})');
  while (rgx.hasMatch(inteiro)) {
    inteiro = inteiro.replaceAllMapped(rgx, (m) => '${m[1]}.${m[2]}');
  }
  return '$inteiro,$dec';
}

class BotaoCheio extends StatelessWidget {
  final double largura, altura;
  final Color cor, textoCor;
  final String texto;
  final VoidCallback? onTap;
  const BotaoCheio({
    super.key,
    required this.largura,
    required this.altura,
    required this.cor,
    required this.texto,
    required this.textoCor,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: largura,
      height: altura,
      child: Material(
        color: cor,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Center(
            child: Text(
              texto,
              style: TextStyle(color: textoCor, fontSize: 13, height: 16 / 13),
            ),
          ),
        ),
      ),
    );
  }
}

class BotaoOutline extends StatelessWidget {
  final double largura, altura;
  final Color bordaCor, textoCor;
  final String texto;
  final VoidCallback? onTap;
  const BotaoOutline({
    super.key,
    required this.largura,
    required this.altura,
    required this.bordaCor,
    required this.texto,
    required this.textoCor,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: largura,
      height: altura,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: bordaCor, width: 1),
            ),
            child: Center(
              child: Text(
                texto,
                style: TextStyle(color: textoCor, fontSize: 13, height: 16 / 13),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
