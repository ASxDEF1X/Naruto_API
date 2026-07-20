import '../../domain/entities/character.dart';

enum CharactersStatus { loading, success, failure }

class CharactersState {
  const CharactersState({
    required this.status,
    this.characters = const [],
    this.errorMessage,
  });

  const CharactersState.loading()
    : status = CharactersStatus.loading,
      characters = const [],
      errorMessage = null;

  final CharactersStatus status;
  final List<Character> characters;
  final String? errorMessage;
}
