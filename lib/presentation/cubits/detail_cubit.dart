import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/character.dart';
import '../../domain/character_repository.dart';
import 'load_state.dart';

class DetailCubit extends Cubit<LoadState<Character>> {
  final CharacterRepository repository;
  final int id;

  DetailCubit(this.repository, this.id) : super(const Loading());

  Future<void> load() async {
    emit(const Loading());
    try {
      final character = await repository.getCharacter(id);
      if (!isClosed) emit(Loaded(character));
    } catch (_) {
      if (!isClosed) emit(const Failed());
    }
  }
}
