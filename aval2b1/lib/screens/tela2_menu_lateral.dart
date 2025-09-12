import 'package:flutter/material.dart';

class Tela2MenuLateral extends StatelessWidget {
  const Tela2MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(child: Container(color: const Color(0x0D1B1B1B))),
          Positioned(
            left: 0, top: 0,
            child: Container(width: 262, height: 779, color: Colors.white),
          ),
          Positioned(
            left: 90, top: 50,
            child: Container(width: 97, height: 97, decoration: const BoxDecoration(color: Color(0xFFD9D9D9), shape: BoxShape.circle)),
          ),
          Positioned(
            left: 31, top: 232,
            child: SizedBox(
              width: 215, height: 43,
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, '/cadastro'),
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Cadastrar novo produto', style: TextStyle(fontSize: 18, height: 22/18)),
                ),
              ),
            ),
          ),
          Positioned(
            left: 31, top: 719,
            child: SizedBox(
              width: 215, height: 43,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Sair', style: TextStyle(fontSize: 18, height: 22/18)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
