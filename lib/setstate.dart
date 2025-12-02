import 'package:flutter/material.dart';

class SetStateDemo extends StatefulWidget {
  const SetStateDemo({super.key});

  @override
  State<SetStateDemo> createState() => _SetStateDemoState();
}

class _SetStateDemoState extends State<SetStateDemo> {
  // For Task 1 & 2
  int _counter = 0;

  // For Task 3
  bool _isVisible = true;

  // For Task 4
  final TextEditingController _itemController = TextEditingController();
  final List<String> _items = [];

  // For Task 5
  Color _boxColor = Colors.red;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 6 — setState Section')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // -----------------------------------------
          // TASK 1 — Counter with Increment Button
          // -----------------------------------------
          const SectionTitle('1) Counter (+ button only)'),
          Text('Count: $_counter', style: const TextStyle(fontSize: 22)),
          ElevatedButton(
            onPressed: () => setState(() => _counter++),
            child: const Text('Increment'),
          ),

          const Divider(height: 40),

          // -----------------------------------------
          // TASK 2 — Counter with Increment & Decrement
          // -----------------------------------------
          const SectionTitle('2) Counter (+ and - buttons)'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                heroTag: 'inc',
                onPressed: () => setState(() => _counter++),
                child: const Icon(Icons.add),
              ),
              const SizedBox(width: 20),
              FloatingActionButton(
                heroTag: 'dec',
                onPressed: () => setState(() => _counter--),
                child: const Icon(Icons.remove),
              ),
            ],
          ),

          const Divider(height: 40),

          // -----------------------------------------
          // TASK 3 — Toggle Visibility
          // -----------------------------------------
          const SectionTitle('3) Toggle Visibility'),
          if (_isVisible)
            const Text('Hello! I am visible.',
                style: TextStyle(fontSize: 18, color: Colors.blue)),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => setState(() => _isVisible = !_isVisible),
            child: Text(_isVisible ? 'Hide Text' : 'Show Text'),
          ),

          const Divider(height: 40),

          // -----------------------------------------
          // TASK 4 — Add Items to List
          // -----------------------------------------
          const SectionTitle('4) Add Items to List'),
          TextField(
            controller: _itemController,
            decoration: const InputDecoration(
              labelText: 'Enter item',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if (_itemController.text.isNotEmpty) {
                setState(() {
                  _items.add(_itemController.text);
                  _itemController.clear();
                });
              }
            },
            child: const Text('Add Item'),
          ),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _items.length,
            itemBuilder: (context, i) {
              return ListTile(
                title: Text(_items[i]),
                leading: const Icon(Icons.circle),
              );
            },
          ),

          const Divider(height: 40),

          // -----------------------------------------
          // TASK 5 — Color Box Changer
          // -----------------------------------------
          const SectionTitle('5) Color Box'),
          Container(
            height: 200,
            width: 200,
            color: _boxColor,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _boxColor = Colors.red),
                child: const Text('Red'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _boxColor = Colors.green),
                child: const Text('Green'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _boxColor = Colors.blue),
                child: const Text('Blue'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------
// Helper widget (Same style as concepts.dart)
// ---------------------------------------------
class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
