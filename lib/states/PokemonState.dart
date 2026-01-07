import 'package:flutter/foundation.dart';
import '../constants/pokemon.dart';
import '../models/pokemon.dart';

/// Global state used by the Pokédex application.
///
/// This class exposes:
/// - the current filtered list of Pokémon,
/// - the favorites set,
/// - simple filters (search by name + filter by type).
class PokemonState extends ChangeNotifier {
  /// Current list displayed in the UI (after filters).
  List<Pokemon> _pokemons = List.from(kAllPokemons);

  /// Set of favorite Pokémon IDs.
  final Set<int> _favorites = {};

  /// Text search filter used on the Pokémon name.
  String _searchQuery = '';

  /// Currently selected type filter (or "Tous" for no filter).
  String _selectedType = 'Tous';

  /// Read-only list of filtered Pokémon.
  List<Pokemon> get pokemons => List.unmodifiable(_pokemons);

  /// Read-only list of favorites based on the current list.
  List<Pokemon> get favorites =>
      _pokemons.where((p) => _favorites.contains(p.id)).toList();

  /// True if the given Pokémon is in the favorites set.
  bool isFavorite(Pokemon pokemon) => _favorites.contains(pokemon.id);

  /// Returns all available types found in the data,
  /// prefixed with "Tous" for the default filter.
  List<String> get availableTypes {
    final typesSet = <String>{};
    for (final p in kAllPokemons) {
      typesSet.addAll(p.types);
    }
    final typesList = typesSet.toList()..sort();
    return ['Tous', ...typesList];
  }

  /// Currently selected type filter.
  String get selectedType => _selectedType;

  /// Adds or removes a Pokémon from the favorites set.
  void toggleFavorite(Pokemon pokemon) {
    if (_favorites.contains(pokemon.id)) {
      _favorites.remove(pokemon.id);
    } else {
      _favorites.add(pokemon.id);
    }
    notifyListeners();
  }

  /// Updates the text search filter and reapplies all filters.
  void filterByName(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  /// Updates the type filter and reapplies all filters.
  void setTypeFilter(String type) {
    _selectedType = type;
    _applyFilters();
  }

  /// Applies both filters (name + type) on the full Pokémon list.
  void _applyFilters() {
    final query = _searchQuery.trim().toLowerCase();

    _pokemons = kAllPokemons.where((p) {
      final matchName =
          query.isEmpty || p.name.toLowerCase().contains(query);
      final matchType =
          _selectedType == 'Tous' || p.types.contains(_selectedType);
      return matchName && matchType;
    }).toList();

    notifyListeners();
  }
}


