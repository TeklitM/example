import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sample_project/pages/card_demo.dart';
import 'package:sample_project/pages/form_demo.dart';
import 'package:sample_project/pages/layout_demo.dart';
import 'package:sample_project/pages/posts_page.dart';
import 'package:sample_project/pages/stateful_demo_page.dart';
import 'package:sample_project/pages/stateless_demo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeMenu(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ("StatelessWidget Demo", const StatelessDemoPage()),
      ("StatefulWidget Demo", const StatefulDemoPage()),
      ("Layouts Demo", const LayoutDemoPage()),
      ("Form Demo", const FormDemoPage()),
      ("Simple Card Demo", const CardDemoPage()),
      ("Api service Demo", PostListPage()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Demo App")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) {
          return ListTile(
            title: Text(items[i].$1),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => Get.to(items[i].$2),
          );
        },
      ),
    );
  }
}
