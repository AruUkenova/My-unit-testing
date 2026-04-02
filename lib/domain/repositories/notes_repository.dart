import '../entities/note.dart';

abstract class NotesRepository {
  Future<void> addNote(Note note);
}