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
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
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

            const SizedBox(height: 10),

            Text('Date: ${event.date}'),

            const SizedBox(height: 5),

            Text('Venue: ${event.venue}'),

            const SizedBox(height: 5),

            Text('Fee: ₹${event.fee}'),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.eventDetails,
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
