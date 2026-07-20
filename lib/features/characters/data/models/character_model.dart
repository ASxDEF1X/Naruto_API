import '../../domain/entities/character.dart';

class CharacterModel extends Character {
  const CharacterModel({required super.name, required super.image});

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    final images = json['images'];

    return CharacterModel(
      name: json['name']?.toString() ?? '',
      image: images is List && images.isNotEmpty ? images.first.toString() : '',
    );
  }
}
