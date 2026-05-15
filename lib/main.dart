import 'package:flutter/material.dart';

void main() {
  runApp(const ZikrSeerahApp());
}

class ZikrSeerahApp extends StatelessWidget {
  const ZikrSeerahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zikr and Seerah',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zikr and Seerah'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const Center(
        child: Text(
          'Welcome to Zikr and Seerah App',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
