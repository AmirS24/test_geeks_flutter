import 'package:flutter/material.dart';
import 'package:test_geeks_flutter/model/character_model.dart';

class CharacterDetailScreen extends StatelessWidget {
  final CharacterModel character;
  final int index;

  const CharacterDetailScreen({super.key, required this.character, required this.index,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(character.name),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: "character_$index",
              child: Image.network(character.imageUrl),
            ),
            const SizedBox(height: 20),
            Text(
              character.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text("Age: ${character.year}"),
          ],
        ),
      ),
    );
  }
}
