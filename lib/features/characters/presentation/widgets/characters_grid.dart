import 'package:flutter/material.dart';

import '../../domain/entities/character.dart';
import 'character_card.dart';

class CharactersGrid extends StatelessWidget {
  const CharactersGrid({super.key, required this.characters});

  final List<Character> characters;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: characters.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        return CharacterCard(character: characters[index]);
      },
    );
  }
}
