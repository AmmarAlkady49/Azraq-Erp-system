import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Column(
        children: [
          const Text('Welcome to the Home Page!'),
          ElevatedButton(
            onPressed: () {
              // Navigate to another page or perform an action
            },
            child: const Text('Go to Details'),
          ),
        ],
      ),
    );
  }
}
