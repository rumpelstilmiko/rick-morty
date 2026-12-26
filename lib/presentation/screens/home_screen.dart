import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/character.dart';
import '../cubits/characters_cubit.dart';
import '../cubits/load_state.dart';
import '../widgets/character_tile.dart';
import '../widgets/error_view.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? _debounce;

  void _onSearch(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<CharactersCubit>().load(value.trim());
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Рик и Морти'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Избранное',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: _onSearch,
              decoration: const InputDecoration(
                hintText: 'Поиск по имени',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<CharactersCubit, LoadState<List<Character>>>(
              builder: (context, state) => switch (state) {
                Loading() => const Center(child: CircularProgressIndicator()),
                Failed() => ErrorView(
                    onRetry: () => context.read<CharactersCubit>().load(),
                  ),
                Loaded(data: final items) when items.isEmpty =>
                  const Center(child: Text('Ничего не найдено')),
                Loaded(data: final items) => ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (_, i) => CharacterTile(character: items[i]),
                  ),
              },
            ),
          ),
        ],
      ),
    );
  }
}
