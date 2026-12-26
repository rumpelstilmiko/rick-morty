import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/character.dart';
import '../domain/character_repository.dart';
import 'character_model.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  static const _favoritesKey = 'favorites';

  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://rickandmortyapi.com/api',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  @override
  Future<List<Character>> getCharacters({String query = ''}) async {
    try {
      final response = await _dio.get(
        '/character',
        queryParameters: query.isEmpty ? null : {'name': query},
      );
      return (response.data['results'] as List)
          .map((e) => CharacterModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return [];
      rethrow;
    }
  }

  @override
  Future<Character> getCharacter(int id) async {
    final response = await _dio.get('/character/$id');
    return CharacterModel.fromJson(response.data);
  }

  @override
  Future<List<Character>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_favoritesKey) ?? [])
        .map((e) => CharacterModel.fromJson(jsonDecode(e)))
        .toList();
  }

  @override
  Future<void> saveFavorites(List<Character> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _favoritesKey,
      favorites.map((c) => jsonEncode(CharacterModel.toJson(c))).toList(),
    );
  }
}
