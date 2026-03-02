import 'package:flutter/foundation.dart';
import '../models/note.dart';
import '../services/database_service.dart';

class NoteProvider extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  List<Note> _notes = [];

  List<Note> get notes => _notes;

  Future<void> loadNotes() async {
    _notes = await _dbService.getNotes();
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _dbService.insertNote(note);
    await loadNotes();
  }

  Future<void> updateNote(Note note) async {
    await _dbService.updateNote(note);
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await _dbService.deleteNote(id);
    await loadNotes();
  }
}
