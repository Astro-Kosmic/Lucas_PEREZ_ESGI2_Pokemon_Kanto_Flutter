import '../models/pokemon.dart';

/// Static list of all Pokémon used in the app.
/// For the TP, this can be extended up to the 151 first Pokémon.
const List<Pokemon> kAllPokemons = [
  Pokemon(
    id: 1,
    name: 'Bulbasaur',
    types: ['Grass', 'Poison'],
    hp: 45,
    attack: 49,
    defense: 49,
    spriteUrl:
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png',
  ),
  Pokemon(
    id: 4,
    name: 'Charmander',
    types: ['Fire'],
    hp: 39,
    attack: 52,
    defense: 43,
    spriteUrl:
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/4.png',
  ),
  Pokemon(
    id: 7,
    name: 'Squirtle',
    types: ['Water'],
    hp: 44,
    attack: 48,
    defense: 65,
    spriteUrl:
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/7.png',
  ),
  // TODO: extend the list up to the 151 first Pokémon if needed.
];

