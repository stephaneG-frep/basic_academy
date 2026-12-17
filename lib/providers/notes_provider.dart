import 'package:flutter/material.dart';
import '../services/storage_service.dart';

/// Une note par leçon, indexée par la clé de la leçon (`niveau-position`).
class NotesProvider extends ChangeNotifier {
  final Map<String, String> _notes = {};

  Map<String, String> get notes => Map.unmodifiable(_notes);

  void loadNotes() {
    _notes
      ..clear()
      ..addAll(StorageService.getNotes());
    notifyListeners();
  }

  String getNote(String lessonId) => _notes[lessonId] ?? '';

  /// Enregistre la note ; un texte vide la supprime.
  Future<void> saveNote(String lessonId, String content) async {
    if (content.trim().isEmpty) {
      _notes.remove(lessonId);
    } else {
      _notes[lessonId] = content;
    }
    notifyListeners();
    await StorageService.setNotes(_notes);
  }

  Future<void> deleteNote(String lessonId) => saveNote(lessonId, '');
}
