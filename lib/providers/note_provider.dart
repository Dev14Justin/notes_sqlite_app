// lib/providers/note_provider.dart
import 'package:flutter/material.dart';
import '../models/note.dart';
import '../repositories/note_repository.dart';

class NoteProvider with ChangeNotifier {
  final NoteRepository _repo = NoteRepository();
  List<Note> _notes = [];
  bool _isLoading = false;

  List<Note> get notes => _notes;
  bool get isLoading => _isLoading;

  Future<void> loadNotes() async {
    _isLoading = true;
    notifyListeners();
    _notes = await _repo.getAllNotes();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _repo.insert(note);
    await loadNotes();
  }

  Future<void> updateNote(Note note) async {
    await _repo.update(note);
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await _repo.delete(id);
    await loadNotes();
  }
}
