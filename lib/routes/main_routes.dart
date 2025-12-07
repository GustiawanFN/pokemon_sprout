import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_sprout/pages/detail_pokemon/page.dart';

import 'package:pokemon_sprout/pages/habitat/page.dart';
import 'package:pokemon_sprout/pages/list_pokemon/page.dart';
import 'package:pokemon_sprout/routes/routes.dart';

final router = FluroRouter.appRouter;

class RouteHabitat extends Handler {
  static const path = '/habitat';
  RouteHabitat()
    : super(
        handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
          return const HabitatPage();
        },
      );

  void register() {
    router.define(path, handler: this);
  }

  static navigate(BuildContext context) {
    router.navigateTo(context, path, clearStack: true, replace: true, transition: TransitionType.fadeIn);
  }
}

class RoutePokemonByHabitat extends Handler {
  static const path = '/habitat/pokemon';
  RoutePokemonByHabitat()
    : super(
        handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
          var arguments = Routes.getArguments(context!) as Map;
          String habitat = arguments["habitatName"];

          return PokemonListByHabitatPage(habitatName: habitat);
        },
      );

  void register() {
    router.define(path, handler: this);
  }

  static navigate({required BuildContext context, required String habitatName}) {
    router.navigateTo(
      context,
      path,
      transition: TransitionType.native,
      routeSettings: RouteSettings(arguments: {"habitatName": habitatName}),
    );
  }
}

class RoutePokemonDetail extends Handler {
  static const path = '/pokemon/detail';
  RoutePokemonDetail()
    : super(
        handlerFunc: (BuildContext? context, Map<String, dynamic> params) {
          var arguments = Routes.getArguments(context!) as Map;
          String name = arguments["name"];

          return PokemonDetailPage(name: name);
        },
      );

  void register() {
    router.define(path, handler: this);
  }

  static navigate({required BuildContext context, required String name}) {
    router.navigateTo(
      context,
      path,
      transition: TransitionType.native,
      routeSettings: RouteSettings(arguments: {"name": name}),
    );
  }
}

class RouteMain {
  static register() {
    RouteHabitat().register();
    RoutePokemonByHabitat().register();
    RoutePokemonDetail().register();
  }
}
