import 'package:json_annotation/json_annotation.dart';
import 'package:pokemon_sprout/data/model/evolution/evolution_detail.dart';

part 'evolution_chain_link.g.dart';

@JsonSerializable(explicitToJson: true)
class EvolutionChainLink {
  final Species species;
  final List<EvolutionDetail> evolution_details;
  final List<EvolutionChainLink> evolves_to;
  final bool is_baby;

  EvolutionChainLink({required this.species, required this.evolution_details, required this.evolves_to, required this.is_baby});

  factory EvolutionChainLink.fromJson(Map<String, dynamic> json) => _$EvolutionChainLinkFromJson(json);

  Map<String, dynamic> toJson() => _$EvolutionChainLinkToJson(this);
}

@JsonSerializable()
class Species {
  final String name;
  final String url; // format: https://pokeapi.co/api/v2/pokemon-species/6/

  Species({required this.name, required this.url});

  factory Species.fromJson(Map<String, dynamic> json) => _$SpeciesFromJson(json);
  Map<String, dynamic> toJson() => _$SpeciesToJson(this);

  int get id => int.parse(url.split("/").where((x) => x.isNotEmpty).last);
}
