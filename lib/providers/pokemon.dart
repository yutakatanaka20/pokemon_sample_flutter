import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/pokemon.dart';
import '../models/pokemon.dart';

final pokemonProvider = FutureProvider.family<Pokemon?, int>(
  (_, id) => fetchPokemonById(id)
);
