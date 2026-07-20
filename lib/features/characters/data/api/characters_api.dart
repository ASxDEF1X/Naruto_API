import 'package:dio/dio.dart';

import '../models/character_model.dart';

class CharactersApi {
  const CharactersApi(this.dio);

  final Dio dio;

  Future<List<CharacterModel>> getCharacters() async {
    final response = await dio.get<Map<String, dynamic>>('/characters');
    final data = response.data;

    if (data == null) {
      return [];
    }

    final characters = data['characters'] as List<dynamic>? ?? [];

    return characters
        .map((item) => CharacterModel.fromJson(item as Map<String, dynamic>))
        .where(
          (character) =>
              character.name.isNotEmpty && character.image.isNotEmpty,
        )
        .toList();
  }
}
