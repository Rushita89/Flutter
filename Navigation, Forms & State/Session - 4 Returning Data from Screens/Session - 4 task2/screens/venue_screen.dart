import 'package:flutter/material.dart';
import '../app_routes.dart';

class VenueScreen extends StatelessWidget {
  const VenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Venue'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.location_on,
              size: 60,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),
            const Text(
              'Event Venues',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const ListTile(
              leading: Icon(Icons.location_city),
              title: Text('Science Centre'),
              subtitle: Text('Surat, Gujarat'),
            ),
            const ListTile(
              leading: Icon(Icons.location_city),
              title: Text('City Auditorium'),
              subtitle: Text('Pune, Maharashtra'),
            ),
            const ListTile(
              leading: Icon(Icons.location_city),
              title: Text('Town Hall'),
              subtitle: Text('Surat, Gujarat'),
            ),
            const ListTile(
              leading: Icon(Icons.location_city),
              title: Text('Kala Bhavan'),
              subtitle: Text('Pune, Maharashtra'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.helpDesk);
              },
              child: const Text('Contact Help Desk'),
            ),
          ],
        ),
      ),
    );
  }
}