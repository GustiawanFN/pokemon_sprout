import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_sprout/data/bloc/pokemon/repo.dart';
import 'package:pokemon_sprout/data/model/evolution/pokemon_evolution_chain.dart';
import 'package:pokemon_sprout/helpers/dio_client.dart';
part 'state.dart';

class EvolutionCubit extends Cubit<EvolutionState> {
  final PokemonRepo repository = PokemonRepo(getDioClient());

  EvolutionCubit() : super(EvolutionInitial());

  bool alreadyLoaded = false;

  Future<void> getEvolution(int chainId) async {
    if (alreadyLoaded) return;
    emit(EvolutionLoading());

    try {
      final data = await repository.getEvolutionChain(chainId);
      alreadyLoaded = true;
      emit(EvolutionSuccess(chain: data));
    } catch (e) {
      emit(EvolutionFailed(message: e.toString()));
    }
  }
}
