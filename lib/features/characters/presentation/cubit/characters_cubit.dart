import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_characters.dart';
import 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit(this.getCharacters) : super(const CharactersState.loading());

  final GetCharacters getCharacters;

  Future<void> loadCharacters() async {
    emit(const CharactersState.loading());

    try {
      final characters = await getCharacters();

      emit(
        CharactersState(
          status: CharactersStatus.success,
          characters: characters,
        ),
      );
    } catch (error) {
      emit(
        CharactersState(
          status: CharactersStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
