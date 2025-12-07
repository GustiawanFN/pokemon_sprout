import 'package:fluro/fluro.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:pokemon_sprout/routes/main_routes.dart';

class Routes {
  static void configureRoutes(FluroRouter router) {
    router.notFoundHandler = Handler(
      handlerFunc: (BuildContext? context, Map<String, List<String>> params) {
        if (kDebugMode) {
          print("ROUTE WAS NOT FOUND !!!");
        }
        return;
      },
    );

    RouteMain.register();
  }

  static Object? getArguments(BuildContext context) {
    return ModalRoute.of(context)?.settings.arguments;
  }
}
