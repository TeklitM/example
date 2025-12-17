import 'package:flutter/material.dart';

class StatelessDemoPage extends StatelessWidget {
  const StatelessDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("StatelessWidget Example")),
      body: const Center(
        child: Text(
          "I never change. I am Stateless!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
