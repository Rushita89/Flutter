import 'package:flutter/material.dart';

import '../models/tutor.dart';
import '../data/tutors_data.dart';
import 'tutor_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  final Map<String, IconData> subjectIcons = const {
    'Mathematics': Icons.calculate,
    'Science': Icons.science,
    'English': Icons.menu_book,
    'Computer': Icons.computer,
  };

  @override
  Widget build(BuildContext context) {
    List<String> subjects = tutorsData
        .map((tutor) => tutor.subject)
        .toSet()
        .toList();

    List<Tutor> topTutors = List<Tutor>.from(tutorsData);

    topTutors.sort(
          (a, b) => b.rating.compareTo(a.rating),
    );

    topTutors = topTutors.take(3).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'Tutor Finder',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Find your tutor',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Choose your favourite subject and start learning.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Explore Subjects',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Subject Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,

              children: subjects.map((subject) {

                int tutorCount = tutorsData
                    .where((tutor) => tutor.subject == subject)
                    .length;

                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(12),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Icon(
                          subjectIcons[subject] ??
                              Icons.school,
                          size: 35,
                          color: Colors.deepPurple,
                        ),

                        const SizedBox(height: 8),

                        Text(
                          subject,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '$tutorCount Tutors',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            const Text(
              'Top rated',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Top 3 Tutor Cards
            ...topTutors.map((tutor) {

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),

                child: InkWell(
                  borderRadius: BorderRadius.circular(12),

                  // Open tutor detail screen
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            TutorDetailScreen(
                              tutor: tutor,
                            ),
                      ),
                    );
                  },

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),

                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.deepPurple,

                      child: Text(
                        tutor.name
                            .split(' ')
                            .map((part) => part[0])
                            .take(2)
                            .join()
                            .toUpperCase(),

                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    title: Text(
                      tutor.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        '${tutor.subject} - ${tutor.city}\n'
                            '₹${tutor.ratePerHour}/hr',
                      ),
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 20,
                        ),

                        Text(
                          tutor.rating.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
