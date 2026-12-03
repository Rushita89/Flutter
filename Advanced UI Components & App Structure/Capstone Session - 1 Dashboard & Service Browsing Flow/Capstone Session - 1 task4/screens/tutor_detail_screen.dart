import 'package:flutter/material.dart';
import '../models/tutor.dart';

class TutorDetailScreen extends StatelessWidget {
  final Tutor tutor;

  const TutorDetailScreen({
    super.key,
    required this.tutor,
  });

  String getInitials(String name) {
    List<String> parts = name.split(' ');

    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }

    return name[0].toUpperCase();
  }

  void requestDemoClass(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Request sent to ${tutor.name}'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'Tutor Details',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 20),

            // Tutor Avatar
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.deepPurple,
              child: Text(
                getInitials(tutor.name),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Tutor Name
            Text(
              tutor.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              tutor.subject,
              style: const TextStyle(
                color: Colors.deepPurple,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 25),

            // Tutor Information Card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: Padding(
                padding: const EdgeInsets.all(15),

                child: Column(
                  children: [

                    // City
                    ListTile(
                      leading: const Icon(
                        Icons.location_city,
                        color: Colors.deepPurple,
                      ),
                      title: const Text('City'),
                      subtitle: Text(tutor.city),
                    ),

                    const Divider(),

                    // Rate
                    ListTile(
                      leading: const Icon(
                        Icons.currency_rupee,
                        color: Colors.deepPurple,
                      ),
                      title: const Text('Rate per hour'),
                      subtitle: Text(
                        '₹${tutor.ratePerHour}/hr',
                      ),
                    ),

                    const Divider(),

                    // Rating
                    ListTile(
                      leading: const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      title: const Text('Rating'),
                      subtitle: Text(
                        '${tutor.rating} / 5.0',
                      ),
                    ),

                    const Divider(),

                    // Experience
                    ListTile(
                      leading: const Icon(
                        Icons.work,
                        color: Colors.deepPurple,
                      ),
                      title: const Text('Teaching Experience'),
                      subtitle: Text(
                        '${tutor.experienceYears} years',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Request Demo Button
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                onPressed: () {
                  requestDemoClass(context);
                },

                icon: const Icon(Icons.send),

                label: const Text(
                  'Request a demo class',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
