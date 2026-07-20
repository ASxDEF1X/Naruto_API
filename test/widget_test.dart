import 'package:dattebayo_flutter/features/characters/data/models/character_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CharacterModel parses name and first image', () {
    final character = CharacterModel.fromJson({
      'name': 'Naruto Uzumaki',
      'images': ['https://example.com/naruto.png'],
    });

    expect(character.name, 'Naruto Uzumaki');
    expect(character.image, 'https://example.com/naruto.png');
  });
}
