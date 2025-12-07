part of 'cubit.dart';

abstract class EvolutionState {
  bool isLoading() => this is EvolutionLoading;
  bool isSuccess() => this is EvolutionSuccess;
  bool isFailed() => this is EvolutionFailed;

  PokemonEvolutionChain get chain => (this as EvolutionSuccess).chain;
  String get error => (this as EvolutionFailed).message;
}

class EvolutionInitial extends EvolutionState {}

class EvolutionLoading extends EvolutionState {}

class EvolutionSuccess extends EvolutionState {
  final PokemonEvolutionChain chain;
  EvolutionSuccess({required this.chain});
}

class EvolutionFailed extends EvolutionState {
  final String message;
  EvolutionFailed({required this.message});
}
