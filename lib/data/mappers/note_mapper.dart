import '../../domain/entities/note.dart';
import '../dto/note_dto.dart';

extension NoteDtoMapper on NoteDto {
  Note toDomain() {
    return Note(
      id: id ?? '',
      title: title ?? 'Untitled',
      content: content ?? '',
      isImportant: (priority ?? 0) > 5,
    );
  }
}