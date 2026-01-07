import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/PokemonState.dart';
import '../widgets/molecules/PokemonCard.dart';
import '../widgets/atoms/PrimaryButton.dart';

/// Settings / favorites page.
///
/// For this TP it mainly exposes:
/// - a short information section,
/// - the navigation to the "About" page,
/// - the list of favorite Pokémon.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemonState = context.watch<PokemonState>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings & Favorites'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Read more about the app, its structure and the '
                      'features implemented.',
                    ),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      label: 'About this Pokédex',
                      onPressed: () {
                        Navigator.pushNamed(context, '/about');
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Favorite Pokémon',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: pokemonState.favorites.isEmpty
                  ? const Center(
                      child: Text('No favorites yet.'),
                    )
                  : ListView.builder(
                      itemCount: pokemonState.favorites.length,
                      itemBuilder: (context, index) {
                        final p = pokemonState.favorites[index];
                        return PokemonCard(
                          pokemon: p,
                          isFavorite: true,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/detail',
                              arguments: p,
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

