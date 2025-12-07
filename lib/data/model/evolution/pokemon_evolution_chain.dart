import 'package:json_annotation/json_annotation.dart';
import 'package:pokemon_sprout/data/model/evolution/evolution_chain_link.dart';

part 'pokemon_evolution_chain.g.dart';

@JsonSerializable()
class PokemonEvolutionChain {
  final int id;
  final EvolutionChainLink chain;

  PokemonEvolutionChain({required this.id, required this.chain});

  factory PokemonEvolutionChain.fromJson(Map<String, dynamic> json) => _$PokemonEvolutionChainFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonEvolutionChainToJson(this);
}
