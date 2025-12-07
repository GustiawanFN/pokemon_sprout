// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evolution_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EvolutionDetail _$EvolutionDetailFromJson(Map<String, dynamic> json) =>
    EvolutionDetail(
      min_level: (json['min_level'] as num?)?.toInt(),
      time_of_day: json['time_of_day'] as String?,
      needs_overworld_rain: json['needs_overworld_rain'] as bool?,
      item: json['item'] == null
          ? null
          : NamedApiResource.fromJson(json['item'] as Map<String, dynamic>),
      trigger:
          NamedApiResource.fromJson(json['trigger'] as Map<String, dynamic>),
      min_affection: (json['min_affection'] as num?)?.toInt(),
      min_happiness: (json['min_happiness'] as num?)?.toInt(),
      min_beauty: (json['min_beauty'] as num?)?.toInt(),
      known_move: json['known_move'] == null
          ? null
          : NamedApiResource.fromJson(
              json['known_move'] as Map<String, dynamic>),
      known_move_type: json['known_move_type'] == null
          ? null
          : NamedApiResource.fromJson(
              json['known_move_type'] as Map<String, dynamic>),
      turn_upside_down: json['turn_upside_down'] as bool?,
      location: json['location'] == null
          ? null
          : NamedApiResource.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EvolutionDetailToJson(EvolutionDetail instance) =>
    <String, dynamic>{
      'min_level': instance.min_level,
      'time_of_day': instance.time_of_day,
      'needs_overworld_rain': instance.needs_overworld_rain,
      'item': instance.item,
      'trigger': instance.trigger,
      'min_affection': instance.min_affection,
      'min_happiness': instance.min_happiness,
      'min_beauty': instance.min_beauty,
      'known_move': instance.known_move,
      'known_move_type': instance.known_move_type,
      'turn_upside_down': instance.turn_upside_down,
      'location': instance.location,
    };

NamedApiResource _$NamedApiResourceFromJson(Map<String, dynamic> json) =>
    NamedApiResource(
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$NamedApiResourceToJson(NamedApiResource instance) =>
    <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
    };
