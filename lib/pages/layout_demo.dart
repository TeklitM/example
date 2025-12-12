import 'package:flutter/material.dart';

class LayoutDemoPage extends StatelessWidget {
  const LayoutDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Layout Demo")),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                color: Colors.red,
                child: const Text("Container 1"),
              ),
              const SizedBox(
                height: 40,
              ),
              Image.asset("assets/images/image.jpg"),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "text 1",
                    style: TextStyle(fontSize: 20),
                  ),
                  Text(
                    "text 2",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              )
            ],
          ),
        ));
  }
}
