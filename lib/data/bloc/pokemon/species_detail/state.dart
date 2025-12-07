part of 'cubit.dart';

abstract class SpeciesDetailState {
  bool isLoading() => this is SpeciesDetailLoading;
  bool isSuccess() => this is SpeciesDetailSuccess;
  bool isFailed() => this is SpeciesDetailFailed;

  PokemonSpeciesDetail get detail => (this as SpeciesDetailSuccess).detail;

  String get error => (this as SpeciesDetailFailed).message;
}

class SpeciesDetailInitial extends SpeciesDetailState {}

class SpeciesDetailLoading extends SpeciesDetailState {}

class SpeciesDetailSuccess extends SpeciesDetailState {
  final PokemonSpeciesDetail detail;

  SpeciesDetailSuccess({required this.detail});
}

class SpeciesDetailFailed extends SpeciesDetailState {
  final String message;
  SpeciesDetailFailed({required this.message});
}
