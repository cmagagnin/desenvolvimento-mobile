import 'package:flutter/material.dart';
import 'dart:math';
import 'tela_resultado.dart'; // importante para acesso à classe ResultadoArgs

class TelaEscolha extends StatelessWidget {
  const TelaEscolha({super.key});

  void navegarParaResultado(BuildContext context, String escolhaUsuario) {
    final List<String> opcoes = ['pedra', 'papel', 'tesoura'];
    final random = Random();
    final escolhaApp = opcoes[random.nextInt(3)];

    Navigator.pushNamed(
      context,
      '/resultado',
      arguments: ResultadoArgs(
        escolhaUsuario: escolhaUsuario,
        escolhaApp: escolhaApp,
      ),
    );
  }

  Widget botao(String imagem, VoidCallback aoPressionar) {
    return GestureDetector(
      onTap: aoPressionar,
      child: Image.asset('assets/images/$imagem.png', width: 97, height: 97),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD80000),
        title: const Text(
          'Pedra,Papel, Tesoura',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 32),
          Image.asset('assets/images/vazio.png', width: 140, height: 140),
          const SizedBox(height: 16),
          const Text('Escolha do APP ( Aleatório )',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              botao('pedra', () => navegarParaResultado(context, 'pedra')),
              botao('papel', () => navegarParaResultado(context, 'papel')),
              botao('tesoura', () => navegarParaResultado(context, 'tesoura')),
            ],
          ),
          const SizedBox(height: 32),
          const Text('Escolha do usuário',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
