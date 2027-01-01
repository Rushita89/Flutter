import 'package:flutter/material.dart';
import '../app_routes.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Event Information',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text('Event Name: Code Carnival'),
            const SizedBox(height: 10),
            const Text('Date: 10 January 2027'),
            const SizedBox(height: 10),
            const Text('Venue: Science Centre, Surat'),
            const SizedBox(height: 10),
            const Text('Entry Fee: ₹200'),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.venue);
              },
              child: const Text('View Venue'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.helpDesk);
              },
              child: const Text('Help Desk'),
            ),
          ],
        ),
      ),
    );
  }
}