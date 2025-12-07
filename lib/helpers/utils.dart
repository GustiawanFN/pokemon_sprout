import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:pokemon_sprout/data/model/evolution/evolution_chain_link.dart';
import 'package:pokemon_sprout/data/model/evolution/evolution_item_data.dart';

class UtilPath {
  static String pathResImages = "assets/images/";
  static String pathResSVG = "assets/svg/";
}

class UtilFunc {
  static MaterialColor getMaterialColor(Color color) {
    final int red = color.red;
    final int green = color.green;
    final int blue = color.blue;

    final Map<int, Color> shades = {
      50: Color.fromRGBO(red, green, blue, .1),
      100: Color.fromRGBO(red, green, blue, .2),
      200: Color.fromRGBO(red, green, blue, .3),
      300: Color.fromRGBO(red, green, blue, .4),
      400: Color.fromRGBO(red, green, blue, .5),
      500: Color.fromRGBO(red, green, blue, .6),
      600: Color.fromRGBO(red, green, blue, .7),
      700: Color.fromRGBO(red, green, blue, .8),
      800: Color.fromRGBO(red, green, blue, .9),
      900: Color.fromRGBO(red, green, blue, 1),
    };

    return MaterialColor(color.value, shades);
  }

  static Color getHabitatColor(String habitat) {
    switch (habitat.toLowerCase()) {
      case 'cave':
        return const Color(0xFF6D5E76);
      case 'forest':
        return const Color(0xFF4CAF50);
      case 'grassland':
        return const Color(0xFFAEE571);
      case 'mountain':
        return const Color(0xFF8D99AE);
      case 'sea':
        return const Color(0xFF4CB4FF);
      case 'urban':
        return const Color(0xFF7B8FA1);
      case 'waters-edge':
        return const Color(0xFF56D8C9);
      case 'rare':
        return const Color(0xFFFFD54F);
      case 'rough-terrain':
        return const Color(0xFFE57373);
      default:
        return Colors.grey.shade300;
    }
  }

  static Color getPrimaryColorByType(String type) {
    switch (type.toLowerCase()) {
      case 'grass':
        return const Color(0xFF68C724);
      case 'water':
        return const Color(0xFF429BED);
      case 'rock':
        return const Color(0xFFBBC7D1);
      case 'bug':
        return const Color(0xFF4BCFB2);
      case 'normal':
        return const Color(0xFF9AB8AC);
      case 'poison':
        return const Color(0xFF094BE8);
      case 'electric':
        return const Color(0xFFE8DD09);
      case 'ground':
        return const Color(0xFFCF9B48);
      case 'ice':
        return const Color(0xFF1BCFE3);
      case 'dark':
        return const Color(0xFF9BBFBF);
      case 'fairy':
        return const Color(0xFF784ABD);
      case 'psychic':
        return const Color(0xFFBC6EE0);
      case 'fighting':
        return const Color(0xFF72AB22);
      case 'ghost':
        return const Color(0xFF42206E);
      case 'fire':
        return const Color(0xFFF08030);
      case 'flying':
        return const Color(0xFFA890F0);
      case 'steel':
        return const Color(0xFFB8B8D0);
      case 'dragon':
        return const Color(0xFF7038F8);

      default:
        return Colors.grey.shade600;
    }
  }

  static List<EvolutionItemData> parseEvolutionChain(EvolutionChainLink chain) {
    final evolutionList = <EvolutionItemData>[];
    EvolutionChainLink currentEvo = chain;

    while (true) {
      evolutionList.add(EvolutionItemData(name: currentEvo.species.name, pokemonId: currentEvo.species.id, isCondition: false));

      if (currentEvo.evolves_to.isEmpty) {
        break;
      }

      final nextEvo = currentEvo.evolves_to.first;

      final details = nextEvo.evolution_details.first;

      String condition = "Level Up";

      if (details.min_level != null) {
        condition = "Lv. ${details.min_level}";
      } else if (details.item != null) {
        condition = details.item!.name.replaceAll('-', ' ');
      } else if (details.trigger.name == 'trade') {
        condition = "Trade";
      } else if (details.min_happiness != null) {
        condition = "High Happiness";
      }

      evolutionList.add(EvolutionItemData(name: '', condition: condition.toUpperCase(), isCondition: true));

      currentEvo = nextEvo;
    }

    return evolutionList;
  }

  // Helper untuk mengelompokkan moves berdasarkan metode belajar
  static Map<String, List<dynamic>> groupMovesByMethod(List<dynamic> moves) {
    final Map<String, List<dynamic>> grouped = {};

    for (final moveEntry in moves) {
      final moveName = moveEntry['move']['name'] as String;
      final detailsList = moveEntry['version_group_details'] as List? ?? [];

      for (final details in detailsList) {
        final method = details['move_learn_method']['name'] as String;
        final level = details['level_learned_at'] as int;

        if (!grouped.containsKey(method)) {
          grouped[method] = [];
        }

        if (method == 'level-up') {
          final existingEntryIndex = grouped[method]!.indexWhere((m) => m['name'] == moveName);
          if (existingEntryIndex == -1) {
            grouped[method]!.add({'name': moveName, 'level': level, 'method': method});
          } else {
            final currentLowestLevel = grouped[method]![existingEntryIndex]['level'] as int;
            if (level < currentLowestLevel) {
              grouped[method]![existingEntryIndex]['level'] = level;
            }
          }
        } else {
          final exists = grouped[method]!.any((m) => m['name'] == moveName);
          if (!exists) {
            grouped[method]!.add({'name': moveName, 'level': level, 'method': method});
          }
        }
      }
    }

    if (grouped.containsKey('level-up')) {
      grouped['level-up']!.sort((a, b) => (a['level'] as int).compareTo(b['level'] as int));
    }

    return grouped;
  }

  static String formatMethodName(String method) {
    switch (method) {
      case 'level-up':
        return 'Level Up Moves';
      case 'machine':
        return 'TM/HM Moves';
      case 'egg':
        return 'Egg Moves';
      case 'tutor':
        return 'Move Tutor';
      default:
        return method.replaceAll('-', ' ').toUpperCase();
    }
  }

  static String formatMoveName(String name) {
    return name.split('-').map((word) => '${word[0].toUpperCase()}${word.substring(1)}').join(' ');
  }
}
