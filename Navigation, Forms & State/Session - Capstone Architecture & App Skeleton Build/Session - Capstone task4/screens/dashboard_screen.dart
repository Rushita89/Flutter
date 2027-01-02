import 'package:flutter/material.dart';
import '../widgets/section_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Vibrance College Fest',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const Row(
              children: [
                Expanded(
                  child: SectionCard(
                    title: 'Events',
                    icon: Icons.event,
                  ),
                ),
                Expanded(
                  child: SectionCard(
                    title: 'My Registrations',
                    icon: Icons.app_registration,
                  ),
                ),
              ],
            ),

            const Row(
              children: [
                Expanded(
                  child: SectionCard(
                    title: 'Schedule',
                    icon: Icons.schedule,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}