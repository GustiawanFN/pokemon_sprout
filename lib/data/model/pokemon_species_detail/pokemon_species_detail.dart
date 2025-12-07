//
import 'package:json_annotation/json_annotation.dart';
part 'pokemon_species_detail.g.dart';

@JsonSerializable()
class PokemonSpeciesDetail {
  final String description;
  final List<String> eggGroups;
  final double maleRatePercent;
  final double femaleRatePercent;
  final String habitat;
  final String color;

  final String evolutionChainUrl;

  PokemonSpeciesDetail({
    required this.description,
    required this.eggGroups,
    required this.maleRatePercent,
    required this.femaleRatePercent,
    required this.habitat,
    required this.color,
    required this.evolutionChainUrl,
  });

  factory PokemonSpeciesDetail.fromJson(Map<String, dynamic> json) {
    // flavor text english
    final flavorList = json['flavor_text_entries'] as List? ?? [];
    String desc = '-';
    for (var f in flavorList) {
      if (f['language']?['name'] == 'en') {
        desc = (f['flavor_text'] as String).replaceAll('\n', ' ').replaceAll('\f', ' ');
        break;
      }
    }

    final eggGroups = (json['egg_groups'] as List? ?? []).map((e) => e['name'] as String).toList();

    final int genderRate = json['gender_rate'] ?? -1;
    final male = genderRate == -1 ? 0.0 : ((8 - genderRate) / 8) * 100;
    final female = genderRate == -1 ? 0.0 : (genderRate / 8) * 100;

    final evoUrl = json['evolution_chain']?['url'] ?? "";

    return PokemonSpeciesDetail(
      description: desc,
      eggGroups: eggGroups,
      maleRatePercent: male,
      femaleRatePercent: female,
      habitat: json['habitat']?['name'] ?? '-',
      color: json['color']?['name'] ?? '-',
      evolutionChainUrl: evoUrl,
    );
  }
}
