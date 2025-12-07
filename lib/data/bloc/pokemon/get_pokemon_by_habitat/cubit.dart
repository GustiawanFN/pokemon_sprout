import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:pokemon_sprout/data/bloc/pokemon/repo.dart';
import 'package:pokemon_sprout/data/model/pokemon_species/pokemon_species.dart';

import 'package:pokemon_sprout/data/model/pokemon_habitat_detail/pokemon_habitat_detail.dart';

import '../../../../../../../helpers/dio_client.dart';

part 'state.dart';

class ListPokemonCubit extends Cubit<ListPokemonState> {
  final PokemonRepo repository = PokemonRepo(getDioClient());
  ListPokemonCubit() : super(InitialPokemon());

  void fetchPokemons(String habitatName) async {
    emit(ProcessingPokemon());

    try {
      final list = await repository.getPokemonsByHabitatRaw(habitatName);
      emit(SuccessPokemon(list));
    } catch (e) {
      emit(FailedPokemon(errorMessage: e.toString()));
    }
  }
}
