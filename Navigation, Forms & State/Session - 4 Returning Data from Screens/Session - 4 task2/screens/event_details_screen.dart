import 'package:flutter/material.dart';
import '../models/event.dart';
import '../models/pass_choice.dart';
import '../app_routes.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() =>
      _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  PassChoice? selectedPass;

  String registrationStatus = 'Registration pending';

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

    final int total = event.fee + (selectedPass?.price ?? 0);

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

            Text('Event Fee: ₹${event.fee}'),

            const SizedBox(height: 15),

            Text(
              selectedPass == null
                  ? 'Pass: Not selected'
                  : 'Pass: ${selectedPass!.name}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              'Total: ₹$total',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 20),

            // Choose Pass Button
            ElevatedButton(
              onPressed: () async {
                final result =
                await Navigator.pushNamed<PassChoice>(
                  context,
                  AppRoutes.passType,
                );

                if (result != null) {
                  setState(() {
                    selectedPass = result;
                  });
                }
              },
              child: const Text('Choose Pass'),
            ),

            const SizedBox(height: 12),

            // Register Button
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed<bool>(
                  context,
                  AppRoutes.register,
                  arguments: {
                    'title': event.title,
                    'total': total,
                  },
                );

                setState(() {
                  if (result == true) {
                    registrationStatus = 'Registration confirmed';
                  } else if (result == false) {
                    registrationStatus = 'Registration cancelled';
                  } else {
                    registrationStatus = 'Registration pending';
                  }
                });
              },
              child: const Text('Register'),
            ),

            const SizedBox(height: 20),

            // Registration Status
            Text(
              registrationStatus,
              style: const TextStyle(
                fontSize: 18,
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