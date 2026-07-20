import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/characters_cubit.dart';
import '../cubit/characters_state.dart';
import '../widgets/characters_grid.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';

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
          return AnimatedCrossFade(
            duration: const Duration(milliseconds: 450),
            crossFadeState: state.status == CharactersStatus.loading
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: const LoadingView(),
            secondChild: switch (state.status) {
              CharactersStatus.success => CharactersGrid(
                characters: state.characters,
              ),
              CharactersStatus.failure => ErrorView(
                message: state.errorMessage ?? 'Unknown error',
                onRetry: context.read<CharactersCubit>().loadCharacters,
              ),
              CharactersStatus.loading => const SizedBox.shrink(),
            },
          );
        },
      ),
    );
  }
}
