import 'package:flutter/material.dart';
import 'package:smooth_star_rating_null_safety/smooth_star_rating_null_safety.dart';

import '../models/filme.dart';
import '../services/filme_service.dart';

class FormFilmeScreen extends StatefulWidget {
  final Filme? filme;

  const FormFilmeScreen({super.key, this.filme});

  @override
  State<FormFilmeScreen> createState() => _FormFilmeScreenState();
}

class _FormFilmeScreenState extends State<FormFilmeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _service = FilmeService();

  final _imagemUrlController = TextEditingController();
  final _tituloController = TextEditingController();
  final _generoController = TextEditingController();
  final _duracaoController = TextEditingController();
  final _descricaoController = TextEditingController();
  final _anoController = TextEditingController();

  String _faixaEtaria = 'Livre';
  double _pontuacao = 0;

  final _faixas = ['Livre', '10', '12', '14', '16', '18'];

  @override
  void initState() {
    super.initState();
    final filme = widget.filme;
    if (filme != null) {
      _imagemUrlController.text = filme.imagemUrl;
      _tituloController.text = filme.titulo;
      _generoController.text = filme.genero;
      _duracaoController.text = filme.duracao.toString();
      _descricaoController.text = filme.descricao;
      _anoController.text = filme.ano.toString();
      _faixaEtaria = filme.faixaEtaria;
      _pontuacao = filme.pontuacao;
    }
  }

  @override
  void dispose() {
    _imagemUrlController.dispose();
    _tituloController.dispose();
    _generoController.dispose();
    _duracaoController.dispose();
    _descricaoController.dispose();
    _anoController.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;

    if (_pontuacao < 0 || _pontuacao > 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pontuação deve ser entre 0 e 5.')),
      );
      return;
    }

    final filme = Filme(
      id: widget.filme?.id,
      imagemUrl: _imagemUrlController.text.trim(),
      titulo: _tituloController.text.trim(),
      genero: _generoController.text.trim(),
      faixaEtaria: _faixaEtaria,
      duracao: int.parse(_duracaoController.text),
      pontuacao: _pontuacao,
      descricao: _descricaoController.text.trim(),
      ano: int.parse(_anoController.text),
    );

    if (widget.filme == null) {
      await _service.adicionarFilme(filme);
    } else {
      await _service.atualizarFilme(filme);
    }

    if (mounted) Navigator.pop(context);
  }

  String? _validarVazio(String? value, String campo) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe $campo';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.filme != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Alterar filme' : 'Cadastrar filme'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _imagemUrlController,
                decoration: const InputDecoration(labelText: 'URL da imagem'),
                validator: (v) => _validarVazio(v, 'a URL da imagem'),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _tituloController,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (v) => _validarVazio(v, 'o título'),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _generoController,
                decoration: const InputDecoration(labelText: 'Gênero'),
                validator: (v) => _validarVazio(v, 'o gênero'),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _faixaEtaria,
                items: _faixas
                    .map(
                      (f) => DropdownMenuItem(
                        value: f,
                        child: Text('Faixa etária: $f'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _faixaEtaria = value;
                    });
                  }
                },
                decoration: const InputDecoration(labelText: 'Faixa etária'),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _duracaoController,
                decoration: const InputDecoration(labelText: 'Duração (min)'),
                keyboardType: TextInputType.number,
                validator: (v) => _validarVazio(v, 'a duração'),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _anoController,
                decoration: const InputDecoration(labelText: 'Ano'),
                keyboardType: TextInputType.number,
                validator: (v) => _validarVazio(v, 'o ano'),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                maxLines: 4,
                validator: (v) => _validarVazio(v, 'a descrição'),
              ),
              const SizedBox(height: 16),
              const Text('Pontuação (0 a 5):'),
              const SizedBox(height: 8),
              SmoothStarRating(
                allowHalfRating: true,
                onRatingChanged: (v) {
                  setState(() {
                    _pontuacao = v;
                  });
                },
                starCount: 5,
                rating: _pontuacao,
                size: 36.0,
                spacing: 4.0,
              ),

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _salvar,
                child: Text(editando ? 'Salvar alterações' : 'Cadastrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
