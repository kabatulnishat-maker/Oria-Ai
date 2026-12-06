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
      backgroundColor: const Color(0xFF100D20),
      appBar: AppBar(
        backgroundColor: const Color(0xFF100D20),
        title: const Text(
          'ORIA',
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            color: Colors.purpleAccent,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const Spacer(),
              Container(
                height: 125,
                width: 125,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF9B5CFF),
                      Color(0xFF4420A8),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purpleAccent.withOpacity(0.35),
                      blurRadius: 35,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.smart_toy_rounded,
                  size: 65,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Hello, I am ORIA',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your AI Companion',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 35),
              const Text(
                'What would you like to talk about?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17),
              ),
              const SizedBox(height: 25),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  _language('বাংলা'),
                  _language('English'),
                  _language('हिन्दी'),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF211B38),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.purpleAccent.withOpacity(0.5),
                  ),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Message ORIA...',
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                    const Icon(
                      Icons.mic_none_rounded,
                      color: Colors.purpleAccent,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.send_rounded,
                      color: Colors.purpleAccent,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Made with love ♡',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _language(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 17,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF292044),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.purpleAccent),
      ),
      child: Text(name),
    );
  }
}
