import 'package:flutter/material.dart';
import '../shared.dart';
import '../app_store.dart';
import '../models/produto.dart';

class Tela4Cadastro extends StatefulWidget {
  const Tela4Cadastro({super.key});
  @override
  State<Tela4Cadastro> createState() => _Tela4CadastroState();
}

class _Tela4CadastroState extends State<Tela4Cadastro> {
  static const double _appBarH = 56;
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _valorCtrl = TextEditingController();
  final _urlCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _nomeCtrl.dispose(); _valorCtrl.dispose(); _urlCtrl.dispose(); _descCtrl.dispose();
    super.dispose();
  }

  double? _parsePreco(String raw) {
    final t = raw.trim().replaceAll('.', '').replaceAll(',', '.');
    return double.tryParse(t);
  }

  void _salvar() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final preco = _parsePreco(_valorCtrl.text);
    if (preco == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Valor inválido')));
      return;
    }
    final p = Produto(
      id: '',
      nome: _nomeCtrl.text.trim(),
      preco: preco,
      imageUrl: _urlCtrl.text.trim().isEmpty
          ? 'assets/images/iPhone-16-Teal-1.png'
          : _urlCtrl.text.trim(),
      descricao: _descCtrl.text.trim(),
    );
    AppStore.I.adicionarProduto(p);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarCinza(onMenu: () => Navigator.pushNamed(context, '/menu')),
      body: Form(
        key: _formKey,
        child: Stack(
          children: [
            const Positioned(left: 46, top: 166 - _appBarH, child: Text('NOME', style: TextStyle(fontSize: 13))),
            const Positioned(left: 46, top: 255 - _appBarH, child: Text('Valor', style: TextStyle(fontSize: 13))),
            const Positioned(left: 46, top: 341 - _appBarH, child: Text('URL imagem', style: TextStyle(fontSize: 13))),
            const Positioned(left: 44, top: 428 - _appBarH, child: Text('Descrição', style: TextStyle(fontSize: 13))),

            Positioned(left: 48, top: 187 - _appBarH, child: _inputBox(303, 53, _nomeCtrl, 'Nome')),
            Positioned(left: 48, top: 276 - _appBarH, child: _inputBox(303, 53, _valorCtrl, 'Valor', TextInputType.number)),
            Positioned(left: 48, top: 362 - _appBarH, child: _inputBox(303, 53, _urlCtrl, 'URL imagem')),

            Positioned(
              left: 46, top: 449 - _appBarH,
              child: Container(
                width: 303, height: 226,
                decoration: BoxDecoration(color: const Color(0xFFD9D9D9), borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.all(12),
                child: TextFormField(
                  controller: _descCtrl, maxLines: null,
                  decoration: const InputDecoration(border: InputBorder.none, hintText: 'Descrição...'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Informe a descrição' : null,
                ),
              ),
            ),

            Positioned(
              left: 89, top: 766 - _appBarH,
              child: BotaoCheio(
                largura: 99, altura: 33, cor: const Color(0xFF1F8F00),
                texto: 'Confirmar', textoCor: Colors.white, onTap: _salvar,
              ),
            ),
            Positioned(
              left: 205, top: 766 - _appBarH,
              child: BotaoOutline(
                largura: 99, altura: 33, bordaCor: const Color(0xFFFF0000),
                texto: 'Cancelar', textoCor: const Color(0xFFFF0000),
                onTap: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputBox(double w, double h, TextEditingController c, String hint, [TextInputType k = TextInputType.text]) {
    return Container(
      width: w, height: h,
      decoration: BoxDecoration(color: const Color(0xFFD9D9D9), borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      child: TextFormField(
        controller: c, keyboardType: k,
        decoration: InputDecoration(hintText: hint, border: InputBorder.none),
        validator: (v) => (v == null || v.trim().isEmpty) ? 'Informe $hint' : null,
      ),
    );
  }
}
