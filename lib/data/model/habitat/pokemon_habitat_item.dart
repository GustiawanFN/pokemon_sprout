import 'package:json_annotation/json_annotation.dart';

part 'pokemon_habitat_item.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class PokemonHabitatItem {
  final String name;
  final String url;

  const PokemonHabitatItem({required this.name, required this.url});

  factory PokemonHabitatItem.fromJson(Map<String, dynamic> json) => _$PokemonHabitatItemFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonHabitatItemToJson(this);
}
