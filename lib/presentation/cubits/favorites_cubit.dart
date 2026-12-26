import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/character.dart';
import '../../domain/character_repository.dart';

class FavoritesCubit extends Cubit<List<Character>> {
  final CharacterRepository repository;

  FavoritesCubit(this.repository) : super(const []);

  Future<void> load() async => emit(await repository.getFavorites());

  Future<void> toggle(Character character) async {
    final exists = state.any((c) => c.id == character.id);
    final updated = exists
        ? state.where((c) => c.id != character.id).toList()
        : [...state, character];
    emit(updated);
    await repository.saveFavorites(updated);
  }
}
