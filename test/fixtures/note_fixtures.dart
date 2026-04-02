import 'package:arutesting/data/dto/note_dto.dart';
import 'package:arutesting/domain/entities/note.dart';

class NoteFixtures {
  static const noteDtoNormal = NoteDto(
    id: '1',
    title: 'Buy milk',
    content: '2 liters',
    priority: 10,
  );

  static const noteDtoWithoutTitle = NoteDto(
    id: '2',
    title: null,
    content: 'No title here',
    priority: 3,
  );

  static const noteDtoWithoutContent = NoteDto(
    id: '3',
    title: 'Empty content',
    content: null,
    priority: 1,
  );

  static const noteDtoWithoutId = NoteDto(
    id: null,
    title: 'Generated',
    content: 'Some text',
    priority: 8,
  );

  static const noteDtoLowPriority = NoteDto(
    id: '5',
    title: 'Regular note',
    content: 'Nothing special',
    priority: 2,
  );

  static const validNote = Note(
    id: '10',
    title: 'Study Flutter',
    content: 'Read about testing',
    isImportant: true,
  );

  static const emptyTitleNote = Note(
    id: '11',
    title: '',
    content: 'Invalid note',
    isImportant: false,
  );
}