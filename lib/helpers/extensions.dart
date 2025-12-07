import 'package:pokemon_sprout/data/model/pokemon_species_detail/pokemon_species_detail.dart';

extension StringX on String {
  String capitalizeFirst() => isEmpty ? this : this[0].toUpperCase() + substring(1);
}

extension SpeciesExt on PokemonSpeciesDetail {
  int get evolutionChainId {
    if (evolutionChainUrl.isEmpty) return 0;
    return int.parse(evolutionChainUrl.split("/").where((e) => e.isNotEmpty).last);
  }
}

extension StringCasingExtension on String {
  String toTitleCase() {
    if (isEmpty) {
      return '';
    }

    return split(RegExp(r'[ -]'))
        .map((word) {
          if (word.isEmpty) return '';
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join(' ');
  }
}
