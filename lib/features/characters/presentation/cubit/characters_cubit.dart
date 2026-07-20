import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_characters.dart';
import 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit(this.getCharacters) : super(const CharactersState.loading());

  static const _minimumLoadingTime = Duration(milliseconds: 900);

  final GetCharacters getCharacters;

  Future<void> loadCharacters() async {
    emit(const CharactersState.loading());
    final minimumLoading = Future<void>.delayed(_minimumLoadingTime);

    try {
      final characters = await getCharacters();
      await minimumLoading;

      if (isClosed) return;

      emit(
        CharactersState(
          status: CharactersStatus.success,
          characters: characters,
        ),
      );
    } catch (error) {
      await minimumLoading;

      if (isClosed) return;

      emit(
        CharactersState(
          status: CharactersStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
