import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:pokemon_sprout/data/bloc/pokemon/repo.dart';
import 'package:pokemon_sprout/data/model/pokemon_detail/pokemon_detail.dart';
import 'package:pokemon_sprout/helpers/dio_client.dart';

part 'state.dart';

class PokemonDetailCubit extends Cubit<PokemonDetailState> {
  final PokemonRepo repository = PokemonRepo(getDioClient());

  PokemonDetailCubit() : super(PokemonDetailInitial());

  Future<void> getPokemonDetail(String name) async {
    try {
      emit(PokemonDetailLoading());

      final detail = await repository.getPokemonDetail(name);

      emit(PokemonDetailSuccess(detail: detail));
    } catch (e) {
      emit(PokemonDetailFailed(message: e.toString()));
    }
  }
}
