import '../../domain/entities/character.dart';
import '../../domain/repositories/characters_repository.dart';
import '../api/characters_api.dart';

class CharactersRepositoryImpl implements CharactersRepository {
  const CharactersRepositoryImpl(this.api);

  final CharactersApi api;

  @override
  Future<List<Character>> getCharacters() {
    return api.getCharacters();
  }
}
