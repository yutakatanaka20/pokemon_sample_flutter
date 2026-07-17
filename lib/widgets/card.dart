import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key, required this.content});

  final Widget content;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(10),
        width: double.infinity,
        height: 150,
        child: Center(
          child: content,
        )
      )
    );
  }
}

class PokemonCard extends StatelessWidget {
  const PokemonCard({super.key, required this.pokemon});

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    return MyCard(
      content: Row(
        spacing: 20,
        children: [
          SizedBox(
            width: 130,
            height: 130,
            child: Image.network(
              pokemon.image.toString(),
              fit: BoxFit.cover,
            ),
          ),
          Flexible(
            child: Text(
              '${pokemon.id} : ${pokemon.name}',
              maxLines: 3,
              style: TextStyle(
                fontSize: 25,
              ),
            ),
          ),
        ],
      )
    );
  }
}