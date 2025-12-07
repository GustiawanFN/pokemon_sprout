// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_habitat_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonHabitatDetail _$PokemonHabitatDetailFromJson(
        Map<String, dynamic> json) =>
    PokemonHabitatDetail(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      pokemon_species: (json['pokemon_species'] as List<dynamic>)
          .map((e) => PokemonSpecies.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PokemonHabitatDetailToJson(
        PokemonHabitatDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'pokemon_species': instance.pokemon_species,
    };
