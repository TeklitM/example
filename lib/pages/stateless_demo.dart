import 'package:flutter/material.dart';

class StatelessDemoPage extends StatelessWidget {
  const StatelessDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stateless Widget Demo")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Center(
            child: Text("Stateless Widget Demo"),
          ),
          const Center(
            child: Text("Stateless Widget Demo"),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("data 1"),
              const Text("data 2"),
            ],
          )
        ],
      ),
    );
  }
}
