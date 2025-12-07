import 'package:dio/dio.dart';
import 'package:pokemon_sprout/data/model/evolution/pokemon_evolution_chain.dart';
import 'package:pokemon_sprout/data/model/pokemon_detail/pokemon_detail.dart';
import 'package:pokemon_sprout/data/model/pokemon_species_detail/pokemon_species_detail.dart';
import 'package:retrofit/retrofit.dart';

import 'package:pokemon_sprout/data/model/pokemon_habitat_detail/pokemon_habitat_detail.dart';

part 'repo.g.dart';

@RestApi()
abstract class PokemonRepo {
  factory PokemonRepo(Dio dio, {String baseUrl}) = _PokemonRepo;

  @GET('/pokemon-habitat/{habitatName}')
  Future<PokemonHabitatDetail> getPokemonsByHabitatRaw(@Path('habitatName') String habitatName);

  @GET('/pokemon/{name}')
  Future<PokemonDetail> getPokemonDetail(@Path('name') String name);

  @GET('/pokemon-species/{name}')
  Future<PokemonSpeciesDetail> getPokemonSpecies(@Path('name') String name);

  @GET('/evolution-chain/{id}')
  Future<PokemonEvolutionChain> getEvolutionChain(@Path('id') int chainId);
}
