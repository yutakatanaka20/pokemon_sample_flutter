import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/pokemon.dart';
import '../widgets/card.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key,});

  final allPokemonsNumber = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Pokemons'),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: allPokemonsNumber,
          itemBuilder: (context, id) => Consumer(
            builder: (context, ref, _) {
              final provider = pokemonProvider(id + 1);
              final asyncResult = ref.watch(provider);

              return asyncResult.when(
                error: (err, _) => MyCard(content: Text('$err')),
                loading: () => const MyCard(content: CircularProgressIndicator()),
                data: (data) => PokemonCard(pokemon: data!)
              );
            },
          )
        )
      ),
    );
  }
}
