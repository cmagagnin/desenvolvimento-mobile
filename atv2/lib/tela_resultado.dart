import 'package:flutter/material.dart';

class ResultadoArgs {
  final String escolhaUsuario;
  final String escolhaApp;

  ResultadoArgs({required this.escolhaUsuario, required this.escolhaApp});
}

class TelaResultado extends StatelessWidget {
  const TelaResultado({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as ResultadoArgs;

    String resultado = '';
    String imagemResultado = '';

    if (args.escolhaUsuario == args.escolhaApp) {
      resultado = 'Empate!';
      imagemResultado = 'empate';
    } else if (
      (args.escolhaUsuario == 'pedra' && args.escolhaApp == 'tesoura') ||
      (args.escolhaUsuario == 'papel' && args.escolhaApp == 'pedra') ||
      (args.escolhaUsuario == 'tesoura' && args.escolhaApp == 'papel')
    ) {
      resultado = 'Você venceu!';
      imagemResultado = 'vitoria';
    } else {
      resultado = 'Você perdeu!';
      imagemResultado = 'derrota';
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD80000),
        title: const Text(
          'Pedra,Papel, Tesoura',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/${args.escolhaApp}.png', width: 140, height: 140),
              const SizedBox(height: 12),
              const Text(
                'Escolha do APP',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              Image.asset('assets/images/${args.escolhaUsuario}.png', width: 140, height: 140),
              const SizedBox(height: 12),
              const Text(
                'Sua Escolha',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              Image.asset('assets/images/$imagemResultado.png', height: 170),
              const SizedBox(height: 12),
              Text(
                resultado,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Jogar novamente',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
