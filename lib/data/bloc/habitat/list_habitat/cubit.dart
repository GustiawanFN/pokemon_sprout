import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_sprout/data/bloc/habitat/repo.dart';
import 'package:pokemon_sprout/data/model/base/base_list_resp.dart';

import 'package:pokemon_sprout/data/model/habitat/pokemon_habitat_item.dart';

import '../../../../../../../helpers/dio_client.dart';

part 'state.dart';

class ListHabitatCubit extends Cubit<ListHabitatState> {
  final HabitatRepo repository = HabitatRepo(getDioClient());
  ListHabitatCubit() : super(Initial());

  void fetchHabitat() async {
    emit(Processing());

    handleListResponse(
      request: () async => repository.getHabitats(),
      onValid: (result) {
        emit(Success(result as BaseListResp<List<PokemonHabitatItem>>));
      },
      onFailed: ({required String errorMessage, int? statusCode, error}) {
        emit(Failed(errorMessage: errorMessage, statusCode: statusCode));
      },
    );
  }
}
