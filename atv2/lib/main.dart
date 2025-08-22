import 'package:flutter/material.dart';
import 'tela_escolha.dart';
import 'tela_resultado.dart';

void main() {
  runApp(const JokenpoApp());
}

class JokenpoApp extends StatelessWidget {
  const JokenpoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jokenpô',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const TelaEscolha(),
        '/resultado': (context) => const TelaResultado(),
      },
    );
  }
}
