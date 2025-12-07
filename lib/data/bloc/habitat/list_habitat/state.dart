part of 'cubit.dart';

abstract class ListHabitatState {
  const ListHabitatState();

  bool isProcessing() {
    return this is Processing;
  }

  bool isSuccess() {
    return this is Success;
  }

  bool isFailed() {
    return this is Failed;
  }

  BaseListResp<List<PokemonHabitatItem>> getData() {
    return (this as Success).data;
  }
}

class Initial extends ListHabitatState {}

class Processing extends ListHabitatState {}

class Success extends ListHabitatState {
  final BaseListResp<List<PokemonHabitatItem>> data;

  const Success(this.data);
}

class Failed extends ListHabitatState {
  final String errorMessage;
  final int? statusCode;

  const Failed({required this.errorMessage, this.statusCode});

  String getErrorMessage() {
    return errorMessage;
  }
}
