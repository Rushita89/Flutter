import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            // Initial Avatar
            const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.deepPurple,
              child: Text(
                'R',
                style: TextStyle(
                  fontSize: 45,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Name
            const Text(
              'Rushita',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Student',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            // Profile Information Card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  children: [

                    const ListTile(
                      leading: Icon(
                        Icons.school,
                        color: Colors.deepPurple,
                      ),
                      title: Text('Class'),
                      subtitle: Text('Class 12'),
                    ),

                    const Divider(),

                    const ListTile(
                      leading: Icon(
                        Icons.location_city,
                        color: Colors.deepPurple,
                      ),
                      title: Text('City'),
                      subtitle: Text('Rajkot'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Preferred Subjects
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Preferred Subjects',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // First Subject
            Card(
              child: const ListTile(
                leading: Icon(
                  Icons.calculate,
                  color: Colors.deepPurple,
                  size: 30,
                ),
                title: Text(
                  'Mathematics',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Second Subject
            Card(
              child: const ListTile(
                leading: Icon(
                  Icons.computer,
                  color: Colors.deepPurple,
                  size: 30,
                ),
                title: Text(
                  'Computer',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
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
