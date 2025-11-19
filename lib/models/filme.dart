class Filme {
  String? id; // id do documento no Firestore
  String imagemUrl;
  String titulo;
  String genero;
  String faixaEtaria;
  int duracao; // em minutos
  double pontuacao; // 0 a 5
  String descricao;
  int ano;

  Filme({
    this.id,
    required this.imagemUrl,
    required this.titulo,
    required this.genero,
    required this.faixaEtaria,
    required this.duracao,
    required this.pontuacao,
    required this.descricao,
    required this.ano,
  });

  Map<String, dynamic> toMap() {
    return {
      'imagemUrl': imagemUrl,
      'titulo': titulo,
      'genero': genero,
      'faixaEtaria': faixaEtaria,
      'duracao': duracao,
      'pontuacao': pontuacao,
      'descricao': descricao,
      'ano': ano,
    };
  }

  factory Filme.fromMap(String id, Map<String, dynamic> map) {
    return Filme(
      id: id,
      imagemUrl: map['imagemUrl'] ?? '',
      titulo: map['titulo'] ?? '',
      genero: map['genero'] ?? '',
      faixaEtaria: map['faixaEtaria'] ?? '',
      duracao: (map['duracao'] ?? 0) as int,
      pontuacao: (map['pontuacao'] ?? 0).toDouble(),
      descricao: map['descricao'] ?? '',
      ano: (map['ano'] ?? 0) as int,
    );
  }
}
