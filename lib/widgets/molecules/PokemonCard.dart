import 'package:flutter/material.dart';
import '../../models/pokemon.dart';

/// Small card widget used to display a Pokémon
/// inside a list (image, name, types, favorite icon).
class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;
  final VoidCallback onTap;
  final bool isFavorite;

  const PokemonCard({
    super.key,
    required this.pokemon,
    required this.onTap,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Card style comes from the global theme.
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Simple network sprite; in a real app
              // this could be cached or loaded from assets.
              Image.network(
                pokemon.spriteUrl,
                width: 64,
                height: 64,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${pokemon.displayId} - ${pokemon.name}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      children: pokemon.types
                          .map(
                            (t) => Chip(
                              label: Text(t),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

