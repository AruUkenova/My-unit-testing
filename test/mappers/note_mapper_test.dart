import 'package:flutter_test/flutter_test.dart';
import 'package:arutesting/data/mappers/note_mapper.dart';
import 'package:arutesting/domain/entities/note.dart';

import '../fixtures/note_fixtures.dart';

void main() {
  group('NoteDtoMapper.toDomain', () {
    test('maps normal dto correctly', () {
      final result = NoteFixtures.noteDtoNormal.toDomain();

      expect(
        result,
        isA<Note>()
            .having((n) => n.id, 'id', '1')
            .having((n) => n.title, 'title', 'Buy milk')
            .having((n) => n.content, 'content', '2 liters')
            .having((n) => n.isImportant, 'isImportant', true),
      );
    });

    test('maps dto with null title to default title', () {
      final result = NoteFixtures.noteDtoWithoutTitle.toDomain();

      expect(result.id, '2');
      expect(result.title, 'Untitled');
      expect(result.content, 'No title here');
      expect(result.isImportant, false);
    });

    test('maps dto with null content to empty string', () {
      final result = NoteFixtures.noteDtoWithoutContent.toDomain();

      expect(result.id, '3');
      expect(result.title, 'Empty content');
      expect(result.content, '');
      expect(result.isImportant, false);
    });

    test('maps dto with null id to empty string', () {
      final result = NoteFixtures.noteDtoWithoutId.toDomain();

      expect(result.id, '');
      expect(result.title, 'Generated');
      expect(result.content, 'Some text');
      expect(result.isImportant, true);
    });

    test('maps low priority dto as not important', () {
      final result = NoteFixtures.noteDtoLowPriority.toDomain();

      expect(result.id, '5');
      expect(result.title, 'Regular note');
      expect(result.content, 'Nothing special');
      expect(result.isImportant, false);
    });
  });
}