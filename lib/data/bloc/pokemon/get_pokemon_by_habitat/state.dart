part of 'cubit.dart';

abstract class ListPokemonState {
  const ListPokemonState();

  bool isProcessing() => this is ProcessingPokemon;
  bool isSuccess() => this is SuccessPokemon;
  bool isFailed() => this is FailedPokemon;

  PokemonHabitatDetail getData() => (this as SuccessPokemon).data;

  List<PokemonSpecies> getListSpecies() => (this as SuccessPokemon).data.pokemon_species;

  String getErrorMessage() => (this as FailedPokemon).errorMessage;
}

class InitialPokemon extends ListPokemonState {}

class ProcessingPokemon extends ListPokemonState {}

class SuccessPokemon extends ListPokemonState {
  final PokemonHabitatDetail data;
  const SuccessPokemon(this.data);
}

class FailedPokemon extends ListPokemonState {
  final String errorMessage;
  const FailedPokemon({required this.errorMessage});
}
