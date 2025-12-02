import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProviderDemo extends StatelessWidget {
  const ProviderDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => UserModel()),
        ChangeNotifierProvider(create: (_) => AdvancedCounterModel()),
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => TodoListModel()),
      ],
      child: Consumer<ThemeModel>(
        builder: (context, theme, child) {
          return MaterialApp(
            theme: theme.isDark ? ThemeData.dark() : ThemeData.light(),
            home: const ProviderHomePage(),
          );
        },
      ),
    );
  }
}

// -------------------------------------------------------------
// MAIN PROVIDER SCREEN
// -------------------------------------------------------------
class ProviderHomePage extends StatelessWidget {
  const ProviderHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 6 — Provider Section'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionTitle("1) CounterModel (increment)"),
          SimpleCounterSection(),

          Divider(height: 40),

          SectionTitle("2) UserModel (username change)"),
          UserSection(),

          Divider(height: 40),

          SectionTitle("3) AdvancedCounterModel (+, -, reset)"),
          AdvancedCounterSection(),

          Divider(height: 40),

          SectionTitle("4) ThemeModel (Dark / Light Mode)"),
          ThemeSwitcherSection(),

          Divider(height: 40),

          SectionTitle("5) TodoListModel (add/remove tasks)"),
          TodoListSection(),
        ],
      ),
    );
  }
}

// ---------------------------------------------
// Helper Title Widget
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

//
// -------------------------------------------------------------
// TASK 1 — Basic CounterModel
// -------------------------------------------------------------
class CounterModel extends ChangeNotifier {
  int count = 0;

  void increment() {
    count++;
    notifyListeners();
  }
}

class SimpleCounterSection extends StatelessWidget {
  const SimpleCounterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>();

    return Column(
      children: [
        Text('Count: ${counter.count}', style: const TextStyle(fontSize: 20)),
        ElevatedButton(
          onPressed: counter.increment,
          child: const Text("Increment"),
        ),
      ],
    );
  }
}

//
// -------------------------------------------------------------
// TASK 2 — UserModel (username change)
// -------------------------------------------------------------
class UserModel extends ChangeNotifier {
  String username = "Guest";

  void setUsername(String name) {
    username = name;
    notifyListeners();
  }
}

class UserSection extends StatelessWidget {
  const UserSection({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Current username: ${user.username}",
            style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 10),
        TextField(
          decoration: const InputDecoration(
            labelText: "Enter new username",
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            context.read<UserModel>().setUsername(value);
          },
        ),
      ],
    );
  }
}

//
// -------------------------------------------------------------
// TASK 3 — AdvancedCounterModel (+, -, reset)
// -------------------------------------------------------------
class AdvancedCounterModel extends ChangeNotifier {
  int value = 0;

  void increment() {
    value++;
    notifyListeners();
  }

  void decrement() {
    value--;
    notifyListeners();
  }

  void reset() {
    value = 0;
    notifyListeners();
  }
}

class AdvancedCounterSection extends StatelessWidget {
  const AdvancedCounterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<AdvancedCounterModel>();

    return Column(
      children: [
        Text("Value: ${counter.value}", style: const TextStyle(fontSize: 20)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: counter.increment,
              child: const Text("+"),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: counter.decrement,
              child: const Text("-"),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: counter.reset,
              child: const Text("Reset"),
            ),
          ],
        ),
      ],
    );
  }
}

//
// -------------------------------------------------------------
// TASK 4 — ThemeModel (Dark/Light Mode Toggle)
// -------------------------------------------------------------
class ThemeModel extends ChangeNotifier {
  bool isDark = false;

  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}

class ThemeSwitcherSection extends StatelessWidget {
  const ThemeSwitcherSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeModel>();

    return Column(
      children: [
        Text("Current theme: ${theme.isDark ? "Dark" : "Light"}",
            style: const TextStyle(fontSize: 18)),
        Switch(
          value: theme.isDark,
          onChanged: (_) => context.read<ThemeModel>().toggleTheme(),
        ),
      ],
    );
  }
}

//
// -------------------------------------------------------------
// TASK 5 — TodoListModel (Add / Remove Tasks)
// -------------------------------------------------------------
class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];

  List<String> get tasks => _tasks;

  void addTask(String text) {
    _tasks.add(text);
    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

class TodoListSection extends StatefulWidget {
  const TodoListSection({super.key});

  @override
  State<TodoListSection> createState() => _TodoListSectionState();
}

class _TodoListSectionState extends State<TodoListSection> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoListModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: "Enter task",
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            if (_controller.text.isNotEmpty) {
              context.read<TodoListModel>().addTask(_controller.text);
              _controller.clear();
            }
          },
          child: const Text("Add Task"),
        ),
        const SizedBox(height: 10),
        ...todos.tasks.asMap().entries.map((entry) {
          final i = entry.key;
          final task = entry.value;

          return ListTile(
            title: Text(task),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => context.read<TodoListModel>().removeTask(i),
            ),
          );
        }),
      ],
    );
  }
}
