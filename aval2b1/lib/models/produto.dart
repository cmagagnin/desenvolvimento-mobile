class Produto {
  final String id;
  final String nome;
  final double preco;
  final String imageUrl;
  final String descricao;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    required this.imageUrl,
    required this.descricao,
  });

  Produto copyWith({
    String? id,
    String? nome,
    double? preco,
    String? imageUrl,
    String? descricao,
  }) {
    return Produto(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      preco: preco ?? this.preco,
      imageUrl: imageUrl ?? this.imageUrl,
      descricao: descricao ?? this.descricao,
    );
  }
}
