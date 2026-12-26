import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/character.dart';
import '../cubits/favorites_cubit.dart';
import '../widgets/character_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: BlocBuilder<FavoritesCubit, List<Character>>(
        builder: (context, items) => items.isEmpty
            ? const Center(child: Text('Пока пусто'))
            : ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, i) => CharacterTile(character: items[i]),
              ),
      ),
    );
  }
}
