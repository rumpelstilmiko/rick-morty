import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/character_repository_impl.dart';
import 'domain/character_repository.dart';
import 'presentation/cubits/characters_cubit.dart';
import 'presentation/cubits/favorites_cubit.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<CharacterRepository>(
      create: (_) => CharacterRepositoryImpl(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                CharactersCubit(context.read<CharacterRepository>())..load(),
          ),
          BlocProvider(
            lazy: false,
            create: (context) =>
                FavoritesCubit(context.read<CharacterRepository>())..load(),
          ),
        ],
        child: MaterialApp(
          title: 'Рик и Морти',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(colorSchemeSeed: Colors.teal),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
