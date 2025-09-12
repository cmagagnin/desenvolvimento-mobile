import 'package:flutter/material.dart';
import '../shared.dart';
import '../app_store.dart';

class Tela7Sucesso extends StatelessWidget {
  const Tela7Sucesso({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned(
            left: 56, top: 232,
            child: SizedBox(
              width: 293, height: 174,
              child: Text('Compra concluída com sucesso!',
                  style: TextStyle(fontSize: 18, height: 22/18, color: Colors.black)),
            ),
          ),
          Positioned(
            left: 77, top: 643,
            child: BotaoCheio(
              largura: 222, altura: 37, cor: const Color(0xFF1F8F00),
              texto: 'Recomeçar', textoCor: Colors.white,
              onTap: () {
                AppStore.I.limparCarrinho();
                Navigator.pushNamedAndRemoveUntil(context, '/tela1', (r) => false);
              },
            ),
          ),
        ],
      ),
    );
  }
}
