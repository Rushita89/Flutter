import 'package:flutter/material.dart';
import '../models/event.dart';
import '../app_routes.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() =>
      _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  String selectedPass = 'No pass selected';

  @override
  Widget build(BuildContext context) {
    final event =
    ModalRoute.of(context)!.settings.arguments as Event?;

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
              const Text(
                'No event selected',
                style: TextStyle(fontSize: 22),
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

            Text('Date: ${event.date}'),
            const SizedBox(height: 12),

            Text('Venue: ${event.venue}'),
            const SizedBox(height: 12),

            Text(
              'Fee: ${event.fee == 0 ? 'Free' : '₹${event.fee}'}',
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed<String>(
                  context,
                  AppRoutes.passType,
                );

                if (!mounted) return;

                if (result != null) {
                  setState(() {
                    selectedPass = result;
                  });
                }
              },
              child: const Text('Choose Pass'),
            ),

            const SizedBox(height: 20),

            Text(
              'Pass chosen: $selectedPass',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}