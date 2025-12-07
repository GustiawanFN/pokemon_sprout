import 'package:json_annotation/json_annotation.dart';
part 'pokemon_detail.g.dart';

@JsonSerializable()
class PokemonDetail {
  final int id;
  final String name;
  final String image;
  final List<String> types;
  final int height;
  final int weight;
  final Map<String, int> stats;
  final List<String> abilities;
  final List<dynamic> moves;

  final String latestCryUrl;

  PokemonDetail({
    required this.id,
    required this.name,
    required this.image,
    required this.types,
    required this.height,
    required this.weight,
    required this.stats,
    required this.abilities,
    required this.moves,
    required this.latestCryUrl,
  });

  factory PokemonDetail.fromJson(Map<String, dynamic> json) {
    final sprites = json['sprites'] ?? {};
    final other = sprites['other'] ?? {};
    final official = other['official-artwork'] ?? {};
    final imageUrl = official['front_default'] ?? sprites['front_default'] ?? '';

    final types = (json['types'] as List? ?? []).map((e) => e['type']['name'] as String).toList();
    final statsMap = <String, int>{};
    for (var s in (json['stats'] as List? ?? [])) {
      statsMap[s['stat']['name'] as String] = (s['base_stat'] as num).toInt();
    }
    final abilities = (json['abilities'] as List? ?? []).map((e) => e['ability']?['name'] as String? ?? '').where((s) => s.isNotEmpty).toList();

    final moves = json['moves'] as List? ?? [];

    final cries = json['cries'] ?? {};
    String latestCryUrl = '';

    if (cries['latest'] is String && (cries['latest'] as String).isNotEmpty) {
      latestCryUrl = cries['latest'] as String;
    } else if (cries['legacy'] is String && (cries['legacy'] as String).isNotEmpty) {
      latestCryUrl = cries['legacy'] as String;
    }

    if (latestCryUrl.isEmpty) {
      latestCryUrl = '';
    }

    return PokemonDetail(
      id: json['id'] as int,
      name: json['name'] as String,
      image: imageUrl as String,
      types: types,
      height: (json['height'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      stats: statsMap,
      abilities: abilities,
      moves: moves,
      latestCryUrl: latestCryUrl,
    );
  }
}
