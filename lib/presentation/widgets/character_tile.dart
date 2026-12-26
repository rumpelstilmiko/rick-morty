import 'package:flutter/material.dart';

import '../../domain/character.dart';
import '../screens/detail_screen.dart';
import 'favorite_button.dart';

class CharacterTile extends StatelessWidget {
  final Character character;
  const CharacterTile({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final color = switch (character.status) {
      'Alive' => Colors.green,
      'Dead' => Colors.red,
      _ => Colors.grey,
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailScreen(id: character.id)),
        ),
        child: Row(
          children: [
            Image.network(
              character.image,
              width: 96,
              height: 96,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.square(
                dimension: 96,
                child: Icon(Icons.broken_image),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(character.name,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.circle, size: 10, color: color),
                      const SizedBox(width: 6),
                      Text(character.status),
                    ],
                  ),
                ],
              ),
            ),
            FavoriteButton(character: character),
          ],
        ),
      ),
    );
  }
}
