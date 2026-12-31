import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fest Explorer'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/events');
              },
              child: const Text('See Events'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/help_desk');
              },
              child: const Text('Help Desk'),
            ),
          ],
        ),
      ),
    );
  }
}