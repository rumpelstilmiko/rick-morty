import 'character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getCharacters({String query = ''});
  Future<Character> getCharacter(int id);
  Future<List<Character>> getFavorites();
  Future<void> saveFavorites(List<Character> favorites);
}
