import 'package:flutter/material.dart';
import '../models/event.dart';
import '../app_routes.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Receive Event safely (it can be null)
    final event =
    ModalRoute.of(context)!.settings.arguments as Event?;

    // Check if Event is null
    if (event == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Event Details'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.event_busy,
                size: 70,
                color: Colors.grey,
              ),
              const SizedBox(height: 20),

              const Text(
                'No event selected',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }

    // Show event details when Event is available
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
            const Icon(
              Icons.celebration,
              size: 60,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),

            Text(
              event.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'Date: ${event.date}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),

            Text(
              'Venue: ${event.venue}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),

            Text(
              'Fee: ${event.fee == 0 ? 'Free' : '₹${event.fee}'}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.register,
                  arguments: {
                    'title': event.title,
                    'fee': event.fee,
                  },
                );
              },
              child: const Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}