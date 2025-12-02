import 'package:flutter/material.dart';

void main() {
  runApp(const Lab6App());
}

class Lab6App extends StatelessWidget {
  const Lab6App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 6 Navigation',
      debugShowCheckedModeBanner: false,
      home: const Lab6HomePage(),
    );
  }
}

class Lab6HomePage extends StatelessWidget {
  const Lab6HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 6 — State Management Overview')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionCard(
            title: '1) Understanding State (concepts.dart)',
            desc: 'Stateless vs Stateful, ProductCard, LikeButton, TextFormField state.',
          ),
          _sectionCard(
            title: '2) Using setState (setstate.dart)',
            desc: 'Counter, visibility toggle, list mutation, color box.',
          ),
          _sectionCard(
            title: '3) Lifting State Up (lifting_state.dart)',
            desc: 'Switch manager, greeting, temperature converter, slider, prop drilling.',
          ),
          _sectionCard(
            title: '4) Provider (provider.dart)',
            desc: 'ChangeNotifier models, theme switcher, todo list, username.',
          ),
          _sectionCard(
            title: '5) Optional Tasks (optional.dart)',
            desc: 'FavoriteModel, shopping cart, async model, settings with Provider.',
          ),
          const SizedBox(height: 30),
          const Text(
            'Note:\nThis main.dart only explains where each section is.\n'
                'To run a specific task, open the corresponding file.\n\n'
                'This is intentional — Flutter apps cannot execute other files like console apps.',
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // UI helper widget
  Widget _sectionCard({required String title, required String desc}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                )),
            const SizedBox(height: 8),
            Text(desc, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
