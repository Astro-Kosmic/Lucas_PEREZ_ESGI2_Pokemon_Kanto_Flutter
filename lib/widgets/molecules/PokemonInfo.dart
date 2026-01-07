import 'package:flutter/material.dart';
import '../../models/pokemon.dart';

/// Detailed widget used on the detail page to display
/// a Pokémon picture, types and basic stats.
class PokemonInfo extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonInfo({super.key, required this.pokemon});

  /// Small helper to display a single stat row with a progress bar.
  Widget _statRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(width: 80, child: Text(label)),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              // 150 is just a rough max value used for visual scaling.
              value: value / 150.0,
            ),
          ),
          const SizedBox(width: 8),
          Text(value.toString()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Image.network(
            pokemon.spriteUrl,
            width: 150,
            height: 150,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '${pokemon.displayId} - ${pokemon.name}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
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
        const SizedBox(height: 16),
        _statRow('HP', pokemon.hp),
        _statRow('ATK', pokemon.attack),
        _statRow('DEF', pokemon.defense),
      ],
    );
  }
}

