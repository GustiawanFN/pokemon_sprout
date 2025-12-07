class EvolutionItemData {
  final String name;
  final String? imageUrl;
  final String? condition;
  final int? pokemonId;
  final bool isCondition;

  EvolutionItemData({required this.name, this.imageUrl, this.condition, this.pokemonId, this.isCondition = false});
}
