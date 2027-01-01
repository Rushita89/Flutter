import 'package:flutter/material.dart';

class PassTypeScreen extends StatelessWidget {
  const PassTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Pass Type'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'General');
              },
              child: const Text('General'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'Workshop');
              },
              child: const Text('Workshop'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'All-Access');
              },
              child: const Text('All-Access'),
            ),
          ],
        ),
      ),
    );
  }
}