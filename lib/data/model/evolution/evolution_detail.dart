import 'package:json_annotation/json_annotation.dart';

part 'evolution_detail.g.dart';

@JsonSerializable()
class EvolutionDetail {
  final int? min_level;
  final String? time_of_day;
  final bool? needs_overworld_rain;

  final NamedApiResource? item;

  final NamedApiResource trigger;

  final int? min_affection;
  final int? min_happiness;
  final int? min_beauty;
  final NamedApiResource? known_move;
  final NamedApiResource? known_move_type;
  final bool? turn_upside_down;
  final NamedApiResource? location;

  EvolutionDetail({
    this.min_level,
    this.time_of_day,
    this.needs_overworld_rain,

    this.item,
    required this.trigger,
    this.min_affection,
    this.min_happiness,
    this.min_beauty,
    this.known_move,
    this.known_move_type,
    this.turn_upside_down,
    this.location,
  });

  factory EvolutionDetail.fromJson(Map<String, dynamic> json) => _$EvolutionDetailFromJson(json);

  Map<String, dynamic> toJson() => _$EvolutionDetailToJson(this);
}

@JsonSerializable()
class NamedApiResource {
  final String name;
  final String url;

  NamedApiResource({required this.name, required this.url});

  factory NamedApiResource.fromJson(Map<String, dynamic> json) => _$NamedApiResourceFromJson(json);
  Map<String, dynamic> toJson() => _$NamedApiResourceToJson(this);
}
