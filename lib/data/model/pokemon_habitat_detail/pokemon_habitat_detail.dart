import 'package:json_annotation/json_annotation.dart';

import 'package:pokemon_sprout/data/model/pokemon_species/pokemon_species.dart';

part 'pokemon_habitat_detail.g.dart';

@JsonSerializable()
class PokemonHabitatDetail {
  final int id;
  final String name;
  final List<PokemonSpecies> pokemon_species;

  PokemonHabitatDetail({required this.id, required this.name, required this.pokemon_species});

  factory PokemonHabitatDetail.fromJson(Map<String, dynamic> json) => _$PokemonHabitatDetailFromJson(json);
  Map<String, dynamic> toJson() => _$PokemonHabitatDetailToJson(this);
}
