import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/PokemonState.dart';
import '../widgets/atoms/TitleMain.dart';
import '../widgets/molecules/PokemonCard.dart';
import '../models/pokemon.dart';

/// Home page showing the main Pokédex list with:
/// - search by name,
/// - filter by type (ChoiceChips),
/// - navigation to details and settings.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemonState = context.watch<PokemonState>();
    final types = pokemonState.availableTypes;
    final selectedType = pokemonState.selectedType;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const TitleMain(text: 'Kanto Pokédex'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search a Pokemon...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => pokemonState.filterByName(value),
            ),
          ),
          const SizedBox(height: 8),

          // Horizontal row of type filters.
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              itemCount: types.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final type = types[index];
                final isSelected = type == selectedType;
                return ChoiceChip(
                  label: Text(type),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      pokemonState.setTypeFilter(type);
                    }
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 4),

          // Main list of Pokémon.
          Expanded(
            child: ListView.builder(
              itemCount: pokemonState.pokemons.length,
              itemBuilder: (context, index) {
                final Pokemon p = pokemonState.pokemons[index];
                final isFav = pokemonState.isFavorite(p);
                return PokemonCard(
                  pokemon: p,
                  isFavorite: isFav,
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
    );
  }
}

