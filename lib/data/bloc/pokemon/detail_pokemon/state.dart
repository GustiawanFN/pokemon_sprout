part of 'cubit.dart';

abstract class PokemonDetailState {
  bool isLoading() => this is PokemonDetailLoading;
  bool isSuccess() => this is PokemonDetailSuccess;
  bool isFailed() => this is PokemonDetailFailed;

  PokemonDetail get detail => (this as PokemonDetailSuccess).detail;

  String get error => (this as PokemonDetailFailed).message;
}

class PokemonDetailInitial extends PokemonDetailState {}

class PokemonDetailLoading extends PokemonDetailState {}

class PokemonDetailSuccess extends PokemonDetailState {
  final PokemonDetail detail;

  PokemonDetailSuccess({required this.detail});
}

class PokemonDetailFailed extends PokemonDetailState {
  final String message;
  PokemonDetailFailed({required this.message});
}
