import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/character.dart';
import '../../domain/character_repository.dart';
import '../cubits/detail_cubit.dart';
import '../cubits/load_state.dart';
import '../widgets/error_view.dart';
import '../widgets/favorite_button.dart';

class DetailScreen extends StatelessWidget {
  final int id;
  const DetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DetailCubit(context.read<CharacterRepository>(), id)..load(),
      child: BlocBuilder<DetailCubit, LoadState<Character>>(
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            title: Text(state is Loaded<Character> ? state.data.name : ''),
            actions: [
              if (state is Loaded<Character>)
                FavoriteButton(character: state.data),
            ],
          ),
          body: switch (state) {
            Loading() => const Center(child: CircularProgressIndicator()),
            Failed() =>
              ErrorView(onRetry: () => context.read<DetailCubit>().load()),
            Loaded(data: final c) => ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        c.image,
                        width: 300,
                        height: 300,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.broken_image, size: 96),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _info('Вид', c.species),
                  _info('Пол', c.gender),
                  _info('Происхождение', c.origin),
                  _info('Местоположение', c.location),
                ],
              ),
          },
        ),
      ),
    );
  }

  Widget _info(String label, String value) =>
      ListTile(title: Text(label), subtitle: Text(value));
}
