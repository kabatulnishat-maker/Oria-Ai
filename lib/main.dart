import 'package:flutter/material.dart';

void main() {
  runApp(const OriaApp());
}

class OriaApp extends StatelessWidget {
  const OriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ORIA AI',
      theme: ThemeData.dark(),
      home: const OriaHome(),
    );
  }
}

class OriaHome extends StatelessWidget {
  const OriaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101020),
      appBar: AppBar(
        title: const Text('ORIA AI'),
        backgroundColor: const Color(0xFF201A40),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.smart_toy, size: 80, color: Colors.purpleAccent),
            SizedBox(height: 20),
            Text(
              'Hello! I am ORIA',
              style: TextStyle(fontSize: 26),
            ),
            SizedBox(height: 10),
            Text('Your AI companion'),
          ],
        ),
      ),
    );
  }
}