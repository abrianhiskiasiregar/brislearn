import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/note_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Referensi collection
  CollectionReference get _notesCollection => _db.collection('learning_notes');

  // Get user ID saat ini
  String get _userId => _auth.currentUser?.uid ?? '';

  // READ - Stream semua catatan milik user yang login
  Stream<List<NoteModel>> getNotes() {
    return _notesCollection
        .where('user_id', isEqualTo: _userId)
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return NoteModel.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  // CREATE - Tambah catatan baru
  Future<void> addNote(NoteModel note) async {
    try {
      await _notesCollection.add(note.toMap());
    } catch (e) {
      throw 'Gagal menambah catatan: $e';
    }
  }

  // UPDATE - Update catatan yang ada
  Future<void> updateNote(NoteModel note) async {
    try {
      if (note.id == null) throw 'ID catatan tidak ditemukan';
      await _notesCollection.doc(note.id).update(note.toMap());
    } catch (e) {
      throw 'Gagal mengupdate catatan: $e';
    }
  }

  // DELETE - Hapus catatan
  Future<void> deleteNote(String noteId) async {
    try {
      await _notesCollection.doc(noteId).delete();
    } catch (e) {
      throw 'Gagal menghapus catatan: $e';
    }
  }

  // Search catatan berdasarkan judul
  Stream<List<NoteModel>> searchNotes(String query) {
    if (query.isEmpty) return getNotes();
    return _notesCollection
        .where('user_id', isEqualTo: _userId)
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              NoteModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .where((note) =>
              note.title.toLowerCase().contains(query.toLowerCase()) ||
              note.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }
}
