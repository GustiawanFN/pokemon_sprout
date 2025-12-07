// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evolution_chain_link.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EvolutionChainLink _$EvolutionChainLinkFromJson(Map<String, dynamic> json) =>
    EvolutionChainLink(
      species: Species.fromJson(json['species'] as Map<String, dynamic>),
      evolution_details: (json['evolution_details'] as List<dynamic>)
          .map((e) => EvolutionDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      evolves_to: (json['evolves_to'] as List<dynamic>)
          .map((e) => EvolutionChainLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      is_baby: json['is_baby'] as bool,
    );

Map<String, dynamic> _$EvolutionChainLinkToJson(EvolutionChainLink instance) =>
    <String, dynamic>{
      'species': instance.species.toJson(),
      'evolution_details':
          instance.evolution_details.map((e) => e.toJson()).toList(),
      'evolves_to': instance.evolves_to.map((e) => e.toJson()).toList(),
      'is_baby': instance.is_baby,
    };

Species _$SpeciesFromJson(Map<String, dynamic> json) => Species(
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$SpeciesToJson(Species instance) => <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
    };
