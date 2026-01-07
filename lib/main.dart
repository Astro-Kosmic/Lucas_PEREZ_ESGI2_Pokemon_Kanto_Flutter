import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/HomePage.dart';
import 'pages/PokemonDetailPage.dart';
import 'pages/SettingsPage.dart';
import 'pages/AboutPage.dart';
import 'states/PokemonState.dart';

void main() {
  runApp(const PokedexApp());
}

/// Root widget of the application.
/// Wraps the MaterialApp with a ChangeNotifierProvider
/// so the Pokémon state is available everywhere.
class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PokemonState(),
      child: MaterialApp(
        title: 'Kanto Pokédex',
        theme: _buildPokedexTheme(),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomePage(),
          '/detail': (context) => const PokemonDetailPage(),
          '/settings': (context) => const SettingsPage(),
          '/about': (context) => const AboutPage(),
        },
      ),
    );
  }
}

/// Builds the global Pokédex theme used by the app.
/// Uses Material 3 with a red seed color and a light background.
ThemeData _buildPokedexTheme() {
  // Main colors for the Pokédex look.
  const pokedexRed = Color(0xFFEF5350);
  const pokedexBackground = Color(0xFFFDF5F5);
  const pokedexDark = Color(0xFF263238);

  final colorScheme = ColorScheme.fromSeed(
    seedColor: pokedexRed,
    brightness: Brightness.light,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: pokedexBackground,

    // App bar styling: red background and white title.
    appBarTheme: const AppBarTheme(
      backgroundColor: pokedexRed,
      foregroundColor: Colors.white,
      centerTitle: false,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),

    // Global card style used in lists and information panels.
    cardTheme: CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // Primary elevated buttons (PrimaryButton, detail actions, etc.).
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: pokedexRed,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Text fields (search bar on the home page).
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: pokedexRed.withOpacity(0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: pokedexRed, width: 2),
      ),
    ),

    // Chips used for type filters and type tags.
    chipTheme: ChipThemeData(
      backgroundColor: Colors.white,
      selectedColor: pokedexRed.withOpacity(0.15),
      labelStyle: const TextStyle(
        color: pokedexDark,
      ),
      secondaryLabelStyle: const TextStyle(
        color: pokedexDark,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: pokedexRed.withOpacity(0.3)),
      ),
    ),

    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
      titleLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: pokedexDark,
      ),
      bodyMedium: TextStyle(
        color: pokedexDark,
      ),
    ),
  );
}


