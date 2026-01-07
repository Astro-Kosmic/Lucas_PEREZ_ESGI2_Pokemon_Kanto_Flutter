import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/states/PokemonState.dart';

/// Basic widget test for the Pokédex application.
///
/// The goal here is just to check that the home screen
/// is built correctly and displays the main title.
void main() {
  testWidgets('Home page shows Kanto Pokédex title',
      (WidgetTester tester) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PokemonState(),
        child: const PokedexApp(),
      ),
    );

    // Verify that the main title is present on the screen.
    expect(find.text('Kanto Pokédex'), findsOneWidget);
  });
}

