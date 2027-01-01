import 'package:flutter/material.dart';
import '../models/event.dart';
import '../widgets/event_card.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  final List<Event> events = const [
    Event(
      title: 'Code Carnival',
      date: '10 January 2027',
      venue: 'Science Centre, Surat',
      fee: 200,
    ),
    Event(
      title: 'Music Mania',
      date: '15 January 2027',
      venue: 'City Auditorium, Pune',
      fee: 350,
    ),
    Event(
      title: 'Dance Battle',
      date: '20 January 2027',
      venue: 'Town Hall, Surat',
      fee: 150,
    ),
    Event(
      title: 'Art and Craft Exhibition',
      date: '25 January 2027',
      venue: 'Kala Bhavan, Pune',
      fee: 100,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            for (final event in events)
              EventCard(event: event),
          ],
        ),
      ),
    );
  }
}