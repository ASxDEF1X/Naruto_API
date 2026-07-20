import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/characters_cubit.dart';
import '../cubit/characters_state.dart';
import '../widgets/characters_state_view.dart';

class CharactersPage extends StatelessWidget {
  const CharactersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dattebayo Characters'),
        actions: [
          IconButton(
            onPressed: context.read<CharactersCubit>().loadCharacters,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: BlocBuilder<CharactersCubit, CharactersState>(
        builder: (context, state) {
          return CharactersStateView(
            state: state,
            onRetry: context.read<CharactersCubit>().loadCharacters,
          );
        },
      ),
    );
  }
}
