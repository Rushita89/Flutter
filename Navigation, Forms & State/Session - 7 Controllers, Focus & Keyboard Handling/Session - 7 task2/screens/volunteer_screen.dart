
import 'package:flutter/material.dart';

class VolunteerScreen extends StatefulWidget {
  const VolunteerScreen({super.key});

  @override
  State<VolunteerScreen> createState() =>
      _VolunteerScreenState();
}

class _VolunteerScreenState extends State<VolunteerScreen> {

  // Text Controllers
  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController collegeController =
  TextEditingController();

  final TextEditingController phoneController =
  TextEditingController();

  // Focus Nodes
  final FocusNode _nameFocus = FocusNode();

  final FocusNode _collegeFocus = FocusNode();

  final FocusNode _phoneFocus = FocusNode();

  String summary = '';

  @override
  void dispose() {
    nameController.dispose();
    collegeController.dispose();
    phoneController.dispose();

    _nameFocus.dispose();
    _collegeFocus.dispose();
    _phoneFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fest Volunteer Registration'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Icon(
              Icons.volunteer_activism,
              size: 70,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 20),

            const Text(
              'Volunteer Details',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // Name Field
            TextField(
              controller: nameController,
              focusNode: _nameFocus,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) {
                _collegeFocus.requestFocus();
              },
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // College Field
            TextField(
              controller: collegeController,
              focusNode: _collegeFocus,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) {
                _phoneFocus.requestFocus();
              },
              decoration: const InputDecoration(
                labelText: 'College',
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Phone Field
            TextField(
              controller: phoneController,
              focusNode: _phoneFocus,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) {
                _phoneFocus.unfocus();
              },
              decoration: const InputDecoration(
                labelText: 'Phone',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            // Show Summary Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    summary =
                    '${nameController.text} – '
                        '${collegeController.text} – '
                        '${phoneController.text}';
                  });
                },
                child: const Text('Show Summary'),
              ),
            ),

            const SizedBox(height: 20),

            // Summary
            Text(
              summary,
              textAlign: TextAlign.center,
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
