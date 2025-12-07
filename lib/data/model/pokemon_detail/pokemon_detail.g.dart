// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonDetail _$PokemonDetailFromJson(Map<String, dynamic> json) =>
    PokemonDetail(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      image: json['image'] as String,
      types: (json['types'] as List<dynamic>).map((e) => e as String).toList(),
      height: (json['height'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      stats: Map<String, int>.from(json['stats'] as Map),
      abilities:
          (json['abilities'] as List<dynamic>).map((e) => e as String).toList(),
      moves: json['moves'] as List<dynamic>,
      latestCryUrl: json['latestCryUrl'] as String,
    );

Map<String, dynamic> _$PokemonDetailToJson(PokemonDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'types': instance.types,
      'height': instance.height,
      'weight': instance.weight,
      'stats': instance.stats,
      'abilities': instance.abilities,
      'moves': instance.moves,
      'latestCryUrl': instance.latestCryUrl,
    };
