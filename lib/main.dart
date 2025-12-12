import 'package:example/pages/form_demo.dart';
import 'package:example/pages/layout_demo.dart';
import 'package:example/pages/stateful_demo.dart';
import 'package:example/pages/stateless_demo.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeMenu(),
    );
  }
}

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ("Stateless Widget Demo", const StatelessDemoPage()),
      ("StatefulWidget Demo", const StatefulDemoPage()),
      ("Layouts Demo", const LayoutDemoPage()),
      ("Form Demo", const FormDemoPage()),
      // ("Simple Card Demo", const CardDemoPage()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Session 2 Demo")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) {
          return ListTile(
            title: Text(items[i].$1),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => items[i].$2),
            ),
          );
        },
      ),
    );
  }
}
