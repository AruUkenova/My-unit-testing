import '../entities/note.dart';
import '../repositories/notes_repository.dart';

class AddNoteUseCase {
  final NotesRepository repository;

  AddNoteUseCase(this.repository);

  Future<void> call(Note note) async {
    if (note.title.trim().isEmpty) {
      throw Exception('Title cannot be empty');
    }

    await repository.addNote(note);
  }
}