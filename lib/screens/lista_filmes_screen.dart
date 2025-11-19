import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../models/filme.dart';
import '../services/filme_service.dart';
import 'form_filme_screen.dart';
import 'detalhes_filme_screen.dart';

class ListaFilmesScreen extends StatefulWidget {
  const ListaFilmesScreen({super.key});

  @override
  State<ListaFilmesScreen> createState() => _ListaFilmesScreenState();
}

class _ListaFilmesScreenState extends State<ListaFilmesScreen> {
  final FilmeService _service = FilmeService();

  void _mostrarAlertaGrupo() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Grupo'),
        content: const Text('Nome do grupo: Seu Grupo Aqui'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _abrirFormulario({Filme? filme}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormFilmeScreen(filme: filme),
      ),
    );
  }

  void _abrirOpcoes(Filme filme) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Exibir dados'),
              onTap: () => Navigator.pop(context, 'detalhes'),
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Alterar'),
              onTap: () => Navigator.pop(context, 'alterar'),
            ),
          ],
        ),
      ),
    );

    if (result == 'detalhes') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetalhesFilmeScreen(filme: filme),
        ),
      );
    } else if (result == 'alterar') {
      _abrirFormulario(filme: filme);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filmes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _mostrarAlertaGrupo,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Filme>>(
        stream: _service.listarFilmesStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar filmes'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final filmes = snapshot.data!;
          if (filmes.isEmpty) {
            return const Center(child: Text('Nenhum filme cadastrado.'));
          }

          return ListView.builder(
            itemCount: filmes.length,
            itemBuilder: (context, index) {
              final filme = filmes[index];

              return Dismissible(
                key: ValueKey(filme.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 16),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                  ),
                ),
                onDismissed: (_) async {
                  if (filme.id != null) {
                    await _service.deletarFilme(filme.id!);
                  }
                },
                child: ListTile(
                  onTap: () => _abrirOpcoes(filme),
                  leading: SizedBox(
                    width: 60,
                    height: 60,
                    child: Image.network(
                      filme.imagemUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.broken_image),
                    ),
                  ),
                  title: Text(filme.titulo),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${filme.genero} • ${filme.ano}'),
                      RatingBarIndicator(
                        rating: filme.pontuacao,
                        itemBuilder: (context, index) => const Icon(
                          Icons.star,
                        ),
                        itemCount: 5,
                        itemSize: 18,
                      ),
                    ],
                  ),
                  trailing: Text('${filme.duracao} min'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
