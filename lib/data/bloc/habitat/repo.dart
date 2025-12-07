import 'package:dio/dio.dart';
import 'package:pokemon_sprout/data/model/base/base_list_resp.dart';

import 'package:pokemon_sprout/data/model/habitat/pokemon_habitat_item.dart';
import 'package:retrofit/retrofit.dart';

part 'repo.g.dart';

@RestApi()
abstract class HabitatRepo {
  factory HabitatRepo(Dio dio) = _HabitatRepo;

  @GET('/pokemon-habitat')
  Future<BaseListResp<List<PokemonHabitatItem>>> getHabitats();
}
