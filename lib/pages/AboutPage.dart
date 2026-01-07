import 'package:flutter/material.dart';

import '../widgets/atoms/TitleMain.dart';

/// Simple "About" page used to explain the context of the TP
/// and the main design choices of the app.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TitleMain(text: 'About this Pokédex'),
            const SizedBox(height: 8),
            const Text(
              'This application is a small Pokédex for the first 151 Pokémon '
              'from the Kanto region. It was developed as part of a Flutter '
              'practical work to practice navigation, state management and '
              'project structure.',
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Main features',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('• List of Kanto Pokémon'),
                    Text('• Search by name'),
                    Text('• Filter by type (Fire, Water, Grass, etc.)'),
                    Text('• Add / remove favorites'),
                    Text('• Detail page with basic stats'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Project structure',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('• models: Pokémon data model'),
                    Text('• constants: static Pokémon list'),
                    Text('• pages: main screens'),
                    Text('• widgets: reusable UI components'),
                    Text('• states: global state with ChangeNotifier'),
                    SizedBox(height: 8),
                    Text(
                      'Navigation is handled with a basic router based on '
                      'named routes from MaterialApp.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Technologies',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('• Flutter (Material Design 3)'),
                    Text('• Dart'),
                    Text('• Provider / ChangeNotifier for state sharing'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Author: Lucas PEREZ - AstroTechs',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}

