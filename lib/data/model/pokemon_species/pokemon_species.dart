import 'package:json_annotation/json_annotation.dart';
part 'pokemon_species.g.dart';

@JsonSerializable()
class PokemonSpecies {
  final String name;
  final String url;

  PokemonSpecies({required this.name, required this.url});

  factory PokemonSpecies.fromJson(Map<String, dynamic> json) => _$PokemonSpeciesFromJson(json);

  String get id => url.split("/").where((s) => s.isNotEmpty).last;

  String get imageUrl => "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png";
}
