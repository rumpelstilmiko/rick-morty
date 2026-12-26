import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/character.dart';
import '../../domain/character_repository.dart';
import 'load_state.dart';

class CharactersCubit extends Cubit<LoadState<List<Character>>> {
  final CharacterRepository repository;
  String _query = '';
  int _requestId = 0;

  CharactersCubit(this.repository) : super(const Loading());

  Future<void> load([String? query]) async {
    _query = query ?? _query;
    final requestId = ++_requestId;
    emit(const Loading());
    try {
      final items = await repository.getCharacters(query: _query);
      if (requestId == _requestId) emit(Loaded(items));
    } catch (_) {
      if (requestId == _requestId) emit(const Failed());
    }
  }
}
