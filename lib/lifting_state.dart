import 'package:flutter/material.dart';

class LiftingStateDemo extends StatelessWidget {
  const LiftingStateDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 6 — Lifting State Up')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionTitle('1) Parent → Child Switch (Solution Task)'),
          SwitchManager(),

          Divider(height: 40),

          SectionTitle('2) Greeting (Parent passes name → Child)'),
          NameManager(),

          Divider(height: 40),

          SectionTitle('3) Temperature Converter'),
          TemperatureConverter(),

          Divider(height: 40),

          SectionTitle('4) Satisfaction Slider'),
          SatisfactionSurvey(),

          Divider(height: 40),

          SectionTitle('5) Prop Drilling (3-level widget tree)'),
          PropDrillingDemo(),
        ],
      ),
    );
  }
}

// ---------------------------------------------
// Helper UI Title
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

//
// -------------------------------------------------------------
// TASK 1 — Parent → Child switch (SOLUTION INCLUDED IN LAB)
// -------------------------------------------------------------
class SwitchManager extends StatefulWidget {
  const SwitchManager({super.key});

  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false;

  void _handleSwitchChanged(bool newValue) {
    setState(() => _isActive = newValue);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('The Switch is: ${_isActive ? "ON" : "OFF"}',
            style: const TextStyle(fontSize: 18)),
        InteractiveSwitch(
          isActive: _isActive,
          onChanged: _handleSwitchChanged,
        ),
      ],
    );
  }
}

class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const InteractiveSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onChanged,
    );
  }
}

//
// -------------------------------------------------------------
// TASK 2 — Parent holds name, child greets
// -------------------------------------------------------------
class NameManager extends StatefulWidget {
  const NameManager({super.key});

  @override
  State<NameManager> createState() => _NameManagerState();
}

class _NameManagerState extends State<NameManager> {
  String _name = "Guest";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Greeting(name: _name),
        const SizedBox(height: 10),
        TextField(
          decoration: const InputDecoration(
            labelText: 'Enter name',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            setState(() => _name = value);
          },
        ),
      ],
    );
  }
}

class Greeting extends StatelessWidget {
  final String name;
  const Greeting({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text('Hello, $name!', style: const TextStyle(fontSize: 18));
  }
}

//
// -------------------------------------------------------------
// TASK 3 — Temperature Converter
// -------------------------------------------------------------
class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});

  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CelsiusInput(
          onChanged: (value) {
            setState(() => _celsius = value);
          },
        ),
        const SizedBox(height: 10),
        FahrenheitDisplay(celsius: _celsius),
      ],
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final ValueChanged<double> onChanged;

  const CelsiusInput({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Enter temperature in Celsius',
        border: OutlineInputBorder(),
      ),
      onChanged: (value) {
        final parsed = double.tryParse(value) ?? 0;
        onChanged(parsed);
      },
    );
  }
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;

  const FahrenheitDisplay({super.key, required this.celsius});

  @override
  Widget build(BuildContext context) {
    final fahrenheit = celsius * 9 / 5 + 32;

    return Text(
      'Fahrenheit: ${fahrenheit.toStringAsFixed(2)}°F',
      style: const TextStyle(fontSize: 18),
    );
  }
}

//
// -------------------------------------------------------------
// TASK 4 — Satisfaction Survey (Slider)
// -------------------------------------------------------------
class SatisfactionSurvey extends StatefulWidget {
  const SatisfactionSurvey({super.key});

  @override
  State<SatisfactionSurvey> createState() => _SatisfactionSurveyState();
}

class _SatisfactionSurveyState extends State<SatisfactionSurvey> {
  double _satisfaction = 5.0;

  String get label {
    if (_satisfaction < 3) return "Awful";
    if (_satisfaction < 7) return "Okay";
    return "Great!";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: _satisfaction,
          min: 0,
          max: 10,
          divisions: 10,
          label: _satisfaction.toString(),
          onChanged: (value) => setState(() => _satisfaction = value),
        ),
        Text('Satisfaction: $label',
            style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}

//
// -------------------------------------------------------------
// TASK 5 — Prop Drilling (Grandparent → Parent → Child)
// -------------------------------------------------------------
class PropDrillingDemo extends StatefulWidget {
  const PropDrillingDemo({super.key});

  @override
  State<PropDrillingDemo> createState() => _PropDrillingDemoState();
}

class _PropDrillingDemoState extends State<PropDrillingDemo> {
  int _counter = 0;

  void _increment() {
    setState(() => _counter++);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Counter: $_counter',
            style: const TextStyle(fontSize: 18)),
        ParentWidget(
          counter: _counter,
          onIncrement: _increment,
        ),
      ],
    );
  }
}

// Parent widget simply passes props down
class ParentWidget extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;

  const ParentWidget({
    super.key,
    required this.counter,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return ChildWidget(
      counter: counter,
      onIncrement: onIncrement,
    );
  }
}

// Child widget where user taps the button
class ChildWidget extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;

  const ChildWidget({
    super.key,
    required this.counter,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onIncrement,
      child: const Text('Increment from Child'),
    );
  }
}
