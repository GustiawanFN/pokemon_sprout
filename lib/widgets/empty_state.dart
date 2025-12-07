import 'package:flutter/material.dart';
import 'package:pokemon_sprout/widgets/images.dart';

class PokemonEmptyState extends StatelessWidget {
  final VoidCallback onReload;

  const PokemonEmptyState({super.key, required this.onReload});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 150,
              child: ImageAsset(filename: 'pokeball_1.png', fit: BoxFit.contain),
            ),

            const SizedBox(height: 24),

            const Text("No Pokémon Found!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

            const SizedBox(height: 8),

            const Text(
              "Looks like this area has no Pokémon.\nTry searching again!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: onReload,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text("Find Pokémon"),
            ),
          ],
        ),
      ),
    );
  }
}

class EvolutionEmptyState extends StatelessWidget {
  final String pokemonName;

  const EvolutionEmptyState({super.key, required this.pokemonName});

  @override
  Widget build(BuildContext context) {
    final String capitalizedName = pokemonName.isEmpty
        ? "This Pokémon"
        : pokemonName
              .split(RegExp(r'[ -]'))
              .map((word) {
                if (word.isEmpty) return '';
                return word[0].toUpperCase() + word.substring(1).toLowerCase();
              })
              .join(' ');

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 100,

              child: ImageAsset(filename: 'pokeball_1.png', fit: BoxFit.contain),
            ),

            const SizedBox(height: 24),

            Text(
              "$capitalizedName is a Final Form!",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              "This Pokémon has reached the peak of its evolutionary power and cannot evolve any further.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class PokemonErrorState extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onReload;
  final Color primaryColor;

  const PokemonErrorState({super.key, required this.errorMessage, required this.onReload, required this.primaryColor});

  Map<String, String> _processErrorMessage() {
    String title;
    String subtitle;

    if (errorMessage.contains("Pokémon not found")) {
      title = "Pokémon Not Found (404)";
      subtitle = "The requested Pokémon could not be found. Try checking the name or ID.";
    } else if (errorMessage.contains("Timeout") || errorMessage.contains("internet connection")) {
      title = "Connection Error";
      subtitle = "Please check your internet connection and try again.";
    } else if (errorMessage.contains("Status")) {
      final RegExp statusRegex = RegExp(r'Status:\s*(\d+)');
      final match = statusRegex.firstMatch(errorMessage);
      final statusCode = match != null ? match.group(1) : 'Server Error';

      title = "API Error ($statusCode)";
      subtitle = "An internal server error occurred. Try again later.";
    } else {
      title = "Loading Failed";
      subtitle = "An unexpected error occurred.";
    }

    return {'title': title, 'subtitle': subtitle};
  }

  @override
  Widget build(BuildContext context) {
    final processed = _processErrorMessage();

    final Color titleColor = processed['title']!.contains("Error") || processed['title']!.contains("404") ? Colors.red.shade600 : Colors.black;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 150,

              child: ImageAsset(filename: 'pokeball_1.png', fit: BoxFit.contain),
            ),

            const SizedBox(height: 24),

            Text(
              processed['title']!,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: titleColor),
            ),

            const SizedBox(height: 8),

            Text(
              processed['subtitle']!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
