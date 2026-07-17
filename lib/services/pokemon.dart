import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

Future<Pokemon?> fetchPokemonById(int id) async {
  final baseUrl = Uri.parse(
    'https://pokeapi.co/api/v2/pokemon/'
  );

  final response = await http.get(
    baseUrl.replace(path: '${baseUrl.path}/$id/'),
  );

  if (response.statusCode == 404) {
    return null;
  } else {
    final Map<String, dynamic> jsonData = json.decode(utf8.decode(response.bodyBytes));
    final pokemon = Pokemon.fromJson(jsonData);
    return pokemon;
  }
}