import 'package:flutter/material.dart';

class StatefulDemoPage extends StatefulWidget {
  const StatefulDemoPage({super.key});

  @override
  State<StatefulDemoPage> createState() => _StatefulDemoPageState();
}

class _StatefulDemoPageState extends State<StatefulDemoPage> {
  int counter = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Stateful Widget Demo")),
        body: Center(
          child: Column(
            children: [
              Text(
                "conter : $counter",
                style: const TextStyle(fontSize: 20, color: Colors.red),
              ),
              const SizedBox(
                height: 40,
              ),
              ElevatedButton(
                  onPressed: () {
                    setState(() {});
                    setState(() {
                      counter++;
                    });
                  },
                  child: const Text("Increment"))
            ],
          ),
        ));
  }
}
