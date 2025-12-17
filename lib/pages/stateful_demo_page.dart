import 'package:flutter/material.dart';

class StatefulDemoPage extends StatefulWidget {
  const StatefulDemoPage({super.key});

  @override
  State<StatefulDemoPage> createState() => _StatefulDemoPageState();
}

class _StatefulDemoPageState extends State<StatefulDemoPage> {
  int counter = 0;

  void increment() {
    setState(() => counter++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("StatefulWidget Example")),
      body: Center(
        child: Text(
          "Counter: $counter",
          style: const TextStyle(fontSize: 24),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}
