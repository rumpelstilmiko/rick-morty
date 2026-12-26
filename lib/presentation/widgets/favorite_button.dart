import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/character.dart';
import '../cubits/favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  final Character character;
  const FavoriteButton({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final isFavorite = context
        .watch<FavoritesCubit>()
        .state
        .any((c) => c.id == character.id);

    return IconButton(
      icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
      color: isFavorite ? Colors.redAccent : null,
      tooltip: isFavorite ? 'Убрать из избранного' : 'В избранное',
      onPressed: () => context.read<FavoritesCubit>().toggle(character),
    );
  }
}
