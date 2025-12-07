import 'package:flutter/material.dart';
import 'package:flutter_flavor/flutter_flavor.dart';
import 'package:pokemon_sprout/my_app.dart';

void main() {
  FlavorConfig(
    name: "Prod",
    color: Colors.red,
    // location: BannerLocation.topStart,
    variables: {"baseAPI": "https://pokeapi.co/api/v2/", "backupAPI": "https://pokeapi.co/api/v2/"},
  );
  runMyApp();
}
