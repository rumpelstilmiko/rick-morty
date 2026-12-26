import '../domain/character.dart';

class CharacterModel extends Character {
  const CharacterModel({
    required super.id,
    required super.name,
    required super.status,
    required super.species,
    required super.gender,
    required super.origin,
    required super.location,
    required super.image,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) => CharacterModel(
        id: json['id'] as int,
        name: json['name'] as String,
        status: json['status'] as String,
        species: json['species'] as String,
        gender: json['gender'] as String,
        origin: json['origin']['name'] as String,
        location: json['location']['name'] as String,
        image: json['image'] as String,
      );

  static Map<String, dynamic> toJson(Character c) => {
        'id': c.id,
        'name': c.name,
        'status': c.status,
        'species': c.species,
        'gender': c.gender,
        'origin': {'name': c.origin},
        'location': {'name': c.location},
        'image': c.image,
      };
}
