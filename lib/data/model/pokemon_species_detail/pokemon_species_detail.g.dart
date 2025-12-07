// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_species_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonSpeciesDetail _$PokemonSpeciesDetailFromJson(
        Map<String, dynamic> json) =>
    PokemonSpeciesDetail(
      description: json['description'] as String,
      eggGroups:
          (json['eggGroups'] as List<dynamic>).map((e) => e as String).toList(),
      maleRatePercent: (json['maleRatePercent'] as num).toDouble(),
      femaleRatePercent: (json['femaleRatePercent'] as num).toDouble(),
      habitat: json['habitat'] as String,
      color: json['color'] as String,
      evolutionChainUrl: json['evolutionChainUrl'] as String,
    );

Map<String, dynamic> _$PokemonSpeciesDetailToJson(
        PokemonSpeciesDetail instance) =>
    <String, dynamic>{
      'description': instance.description,
      'eggGroups': instance.eggGroups,
      'maleRatePercent': instance.maleRatePercent,
      'femaleRatePercent': instance.femaleRatePercent,
      'habitat': instance.habitat,
      'color': instance.color,
      'evolutionChainUrl': instance.evolutionChainUrl,
    };
