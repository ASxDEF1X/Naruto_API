import 'package:flutter/material.dart';

import '../cubit/characters_state.dart';
import 'characters_grid.dart';
import 'error_view.dart';
import 'loading_view.dart';

class CharactersStateView extends StatelessWidget {
  const CharactersStateView({
    super.key,
    required this.state,
    required this.onRetry,
  });

  final CharactersState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return AnimatedCrossFade(
          duration: const Duration(milliseconds: 650),
          reverseDuration: const Duration(milliseconds: 300),
          firstCurve: Curves.easeOut,
          secondCurve: Curves.easeIn,
          sizeCurve: Curves.easeInOut,
          crossFadeState: state.status == CharactersStatus.loading
              ? CrossFadeState.showFirst
              : CrossFadeState.showSecond,
          firstChild: _FullSizeChild(
            constraints: constraints,
            child: const LoadingView(key: ValueKey('loader')),
          ),
          secondChild: _FullSizeChild(
            constraints: constraints,
            child: switch (state.status) {
              CharactersStatus.success => CharactersGrid(
                key: const ValueKey('success'),
                characters: state.characters,
              ),
              CharactersStatus.failure => ErrorView(
                key: const ValueKey('failure'),
                message: state.errorMessage ?? 'Unknown error',
                onRetry: onRetry,
              ),
              CharactersStatus.loading => const SizedBox.shrink(
                key: ValueKey('empty'),
              ),
            },
          ),
        );
      },
    );
  }
}

class _FullSizeChild extends StatelessWidget {
  const _FullSizeChild({required this.constraints, required this.child});

  final BoxConstraints constraints;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: constraints.maxWidth,
      height: constraints.maxHeight,
      child: child,
    );
  }
}
