/// Basic model representing a single Pokémon entry.
class Pokemon {
  /// National Pokédex ID (1–151 for this app).
  final int id;

  /// Display name of the Pokémon (e.g. "Bulbasaur").
  final String name;

  /// List of types (e.g. ["Grass", "Poison"]).
  final List<String> types;

  /// Simple base stats used for the detail page.
  final int hp;
  final int attack;
  final int defense;

  /// URL of the sprite image.
  final String spriteUrl;

  const Pokemon({
    required this.id,
    required this.name,
    required this.types,
    required this.hp,
    required this.attack,
    required this.defense,
    required this.spriteUrl,
  });

  /// Returns the Pokédex ID with a leading '#'
  /// and zero padding: 1 -> "#001".
  String get displayId => '#${id.toString().padLeft(3, '0')}';
}

