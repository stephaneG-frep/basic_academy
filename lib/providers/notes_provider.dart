import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class NotesProvider extends ChangeNotifier {
  final Map<String, String> _notes = {};

  Map<String, String> get notes => _notes;

  void loadNotes() {
    final data = StorageService.getNotes();
    _notes.addAll(data);
    notifyListeners();
  }

  String getNote(String lessonId) => _notes[lessonId] ?? '';

  Future<void> saveNote(String lessonId, String content) async {
    if (content.trim().isEmpty) {
      _notes.remove(lessonId);
    } else {
      _notes[lessonId] = content;
    }
    await StorageService.setNotes(_notes);
    notifyListeners();
  }
}
