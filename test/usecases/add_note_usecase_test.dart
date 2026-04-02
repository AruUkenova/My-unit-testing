import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:arutesting/domain/entities/note.dart';
import 'package:arutesting/domain/repositories/notes_repository.dart';
import 'package:arutesting/domain/usecases/add_note_usecase.dart';

import '../fixtures/note_fixtures.dart';

class MockNotesRepository extends Mock implements NotesRepository {}

// Fake class for mocktail
class FakeNote extends Fake implements Note {}

void main() {
  late MockNotesRepository repository;
  late AddNoteUseCase useCase;

  setUpAll(() {
    registerFallbackValue(FakeNote());
  });

  setUp(() {
    repository = MockNotesRepository();
    useCase = AddNoteUseCase(repository);
  });

  group('AddNoteUseCase', () {
    test('calls repository.addNote once with valid note', () async {
      // Arrange
      when(() => repository.addNote(any())).thenAnswer((_) async {});

      // Act
      await useCase(NoteFixtures.validNote);

      // Assert
      verify(() => repository.addNote(NoteFixtures.validNote)).called(1);
      verifyNoMoreInteractions(repository);
    });

    test('throws exception when title is empty', () async {
      // Act + Assert
      expect(
        () => useCase(NoteFixtures.emptyTitleNote),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('Title cannot be empty'),
          ),
        ),
      );

      verifyNever(() => repository.addNote(any()));
    });

    test('throws exception when repository fails', () async {
      // Arrange
      when(() => repository.addNote(any()))
          .thenThrow(Exception('Database error'));

      // Act + Assert
      expect(
        () => useCase(NoteFixtures.validNote),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('Database error'),
          ),
        ),
      );

      verify(() => repository.addNote(NoteFixtures.validNote)).called(1);
    });
  });
}