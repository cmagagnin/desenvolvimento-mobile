import 'package:flutter/material.dart';
import 'screens/tela1_catalogo.dart';
import 'screens/tela2_menu_lateral.dart';
import 'screens/tela3_modal_detalhe.dart';
import 'screens/tela4_cadastro.dart';
import 'screens/tela5_carrinho.dart';
import 'screens/tela6_pagamento.dart';
import 'screens/tela7_sucesso.dart';

void main() {
  runApp(const AppPDV());
}

class AppPDV extends StatelessWidget {
  const AppPDV({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PDV',
      debugShowCheckedModeBanner: false,
      initialRoute: '/tela1',
      routes: {
        '/tela1': (_) => const Tela1Catalogo(),
        '/menu': (_) => const Tela2MenuLateral(),
        '/detalhe': (_) => const Tela3ModalDetalhe(),
        '/cadastro': (_) => const Tela4Cadastro(),
        '/carrinho': (_) => const Tela5Carrinho(),
        '/pagamento': (_) => const Tela6Pagamento(),
        '/sucesso': (_) => const Tela7Sucesso(),
      },
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1F8F00)),
      ),
    );
  }
}
