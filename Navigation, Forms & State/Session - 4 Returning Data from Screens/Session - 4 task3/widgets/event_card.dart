import 'package:flutter/material.dart';
import '../models/event.dart';
import '../app_routes.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            Text('Date: ${event.date}'),
            Text('Venue: ${event.venue}'),
            Text('Fee: ${event.fee == 0 ? 'Free' : '₹${event.fee}'}'),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.eventDetails,
                  arguments: event,
                );
              },
              child: const Text('View Details'),
            ),
          ],
        ),
      ),
    );
  }
}