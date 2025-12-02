import 'package:flutter/material.dart';

class ConceptsDemo extends StatelessWidget {
  const ConceptsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 6 — Concepts Overview')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionTitle('1) Stateless: StaticProfileCard'),
          StaticProfileCard(),

          SizedBox(height: 20),
          SectionTitle('2) Stateful: InteractiveProfileCard'),
          InteractiveProfileCard(),

          SizedBox(height: 20),
          SectionTitle('3) Stateless ProductCard'),
          ProductCard(productName: 'MacBook Pro', price: 1999.99),

          SizedBox(height: 20),
          SectionTitle('4) LikeButton (Static)'),
          LikeButtonStatic(),

          SizedBox(height: 20),
          SectionTitle('5) LikeButton (Interactive)'),
          LikeButtonInteractive(),

          SizedBox(height: 20),
          SectionTitle('6) TextFormField Updating Username'),
          UsernameLiveInput(),
        ],
      ),
    );
  }
}

// ---------------------------------------------
// UI Helper
// ---------------------------------------------
class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }
}

// ---------------------------------------------
// TASK 1 — Stateless StaticProfileCard
// ---------------------------------------------
class StaticProfileCard extends StatelessWidget {
  const StaticProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('John Doe'),
        subtitle: Text('john.doe@email.com'),
      ),
    );
  }
}

// ---------------------------------------------
// TASK 1 — Stateful InteractiveProfileCard
// (but still static UI for now)
// ---------------------------------------------
class InteractiveProfileCard extends StatefulWidget {
  const InteractiveProfileCard({super.key});

  @override
  State<InteractiveProfileCard> createState() =>
      _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<InteractiveProfileCard> {
  // future interactive behavior goes here

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('Jane Smith'),
        subtitle: Text('jane.smith@email.com'),
      ),
    );
  }
}

// ---------------------------------------------
// TASK 2 — ProductCard (Stateless)
// ---------------------------------------------
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(productName),
        subtitle: Text('\$${price.toStringAsFixed(2)}'),
      ),
    );
  }
}

// ---------------------------------------------
// TASK 3 — LikeButton (Static)
// ---------------------------------------------
class LikeButtonStatic extends StatelessWidget {
  const LikeButtonStatic({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.favorite_border, size: 40);
  }
}

// ---------------------------------------------
// TASK 4 — LikeButton (Interactive)
// ---------------------------------------------
class LikeButtonInteractive extends StatefulWidget {
  const LikeButtonInteractive({super.key});

  @override
  State<LikeButtonInteractive> createState() => _LikeButtonInteractiveState();
}

class _LikeButtonInteractiveState extends State<LikeButtonInteractive> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() => _isLiked = !_isLiked);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : null,
        size: 40,
      ),
      onPressed: _toggleLike,
    );
  }
}

// ---------------------------------------------
// TASK 5 — Username live update with TextField
// ---------------------------------------------
class UsernameLiveInput extends StatefulWidget {
  const UsernameLiveInput({super.key});

  @override
  State<UsernameLiveInput> createState() => _UsernameLiveInputState();
}

class _UsernameLiveInputState extends State<UsernameLiveInput> {
  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(labelText: 'Enter your name'),
          onChanged: (value) => setState(() => _userName = value),
        ),
        const SizedBox(height: 10),
        Text(
          'Current name: $_userName',
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
