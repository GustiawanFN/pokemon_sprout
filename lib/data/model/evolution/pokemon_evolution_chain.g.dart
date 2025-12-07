// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_evolution_chain.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonEvolutionChain _$PokemonEvolutionChainFromJson(
        Map<String, dynamic> json) =>
    PokemonEvolutionChain(
      id: (json['id'] as num).toInt(),
      chain: EvolutionChainLink.fromJson(json['chain'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonEvolutionChainToJson(
        PokemonEvolutionChain instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chain': instance.chain,
    };
