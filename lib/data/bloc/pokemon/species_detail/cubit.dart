import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:pokemon_sprout/data/bloc/pokemon/repo.dart';

import 'package:pokemon_sprout/data/model/pokemon_species_detail/pokemon_species_detail.dart';
import 'package:pokemon_sprout/helpers/dio_client.dart';

part 'state.dart';

class SpeciesDetailCubit extends Cubit<SpeciesDetailState> {
  final PokemonRepo repository = PokemonRepo(getDioClient());

  SpeciesDetailCubit() : super(SpeciesDetailInitial());

  Future<void> getSpeciesDetail(String name) async {
    try {
      emit(SpeciesDetailLoading());

      final detail = await repository.getPokemonSpecies(name);

      emit(SpeciesDetailSuccess(detail: detail));
    } catch (e) {
      emit(SpeciesDetailFailed(message: e.toString()));
    }
  }
}
