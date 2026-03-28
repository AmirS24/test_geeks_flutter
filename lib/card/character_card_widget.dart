import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_geeks_flutter/model/character_model.dart';

class CharacterCardWidget extends StatelessWidget{
  final CharacterModel character;
  const CharacterCardWidget({super.key, required this.character});

  @override
  Widget build(BuildContext context){
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            blurRadius: 5,
            offset: const Offset(0, 2))]
      ),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: CachedNetworkImage(imageUrl: character.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 200,
                color: Colors.grey,
                child: const Center(child: CircularProgressIndicator()),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(30),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(character.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              ],),)
        ],
      ),
    );
  }
}
