import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pokemon.dart';
import '../states/PokemonState.dart';
import '../widgets/molecules/PokemonInfo.dart';

/// Detail page for a single Pokémon.
/// Displays the full info and allows toggling favorites.
class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The Pokémon instance is passed through the route arguments.
    final Pokemon pokemon =
        ModalRoute.of(context)!.settings.arguments as Pokemon;

    final pokemonState = context.watch<PokemonState>();
    final isFavorite = pokemonState.isFavorite(pokemon);

    return Scaffold(
      appBar: AppBar(
        title: Text(pokemon.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PokemonInfo(pokemon: pokemon),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<PokemonState>().toggleFavorite(pokemon);
                },
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                ),
                label: Text(
                  isFavorite
                      ? 'Remove from favorites'
                      : 'Add to favorites',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

