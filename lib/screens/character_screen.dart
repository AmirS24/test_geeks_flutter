import 'package:flutter/material.dart';
import 'package:test_geeks_flutter/card/character_card_widget.dart';
import 'package:test_geeks_flutter/model/character_model.dart';
import 'character_detail_screen.dart';

class CharacterScreen extends StatefulWidget {
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  final List<CharacterModel> listCharacter = getCharacterImage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Row(
                children: [
                  Text("Characters", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: listCharacter.length,
                  itemBuilder: (context, index) {
                    final item = listCharacter[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => CharacterDetailScreen(character: item, index: index,),
                          ),
                        );
                      },
                      child: CharacterCardWidget(character: item),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
