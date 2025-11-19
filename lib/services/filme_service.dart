import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/filme.dart';

class FilmeService {
  final CollectionReference _filmesRef =
      FirebaseFirestore.instance.collection('filmes');

  // Criar filme
  Future<void> adicionarFilme(Filme filme) async {
    await _filmesRef.add(filme.toMap());
  }

  // Atualizar filme
  Future<void> atualizarFilme(Filme filme) async {
    if (filme.id == null) return;
    await _filmesRef.doc(filme.id).update(filme.toMap());
  }

  // Deletar filme
  Future<void> deletarFilme(String id) async {
    await _filmesRef.doc(id).delete();
  }

  // Listar filmes em tempo real
  Stream<List<Filme>> listarFilmesStream() {
    return _filmesRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Filme.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }
}
