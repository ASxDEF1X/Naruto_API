import '../entities/character.dart';
import '../repositories/characters_repository.dart';

class GetCharacters {
  const GetCharacters(this.repository);

  final CharactersRepository repository;

  Future<List<Character>> call() {
    return repository.getCharacters();
  }
}
