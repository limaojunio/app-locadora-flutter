import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../models/filme.dart';

class DetalhesFilmeScreen extends StatelessWidget {
  final Filme filme;

  const DetalhesFilmeScreen({super.key, required this.filme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(filme.titulo),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                filme.imagemUrl,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image, size: 80),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              filme.titulo,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('${filme.genero} • ${filme.ano}'),
            Text('Faixa etária: ${filme.faixaEtaria}'),
            Text('Duração: ${filme.duracao} min'),
            const SizedBox(height: 8),
            RatingBarIndicator(
              rating: filme.pontuacao,
              itemBuilder: (context, index) => const Icon(
                Icons.star,
              ),
              itemCount: 5,
              itemSize: 24,
            ),
            const SizedBox(height: 16),
            const Text(
              'Descrição',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(filme.descricao),
          ],
        ),
      ),
    );
  }
}
