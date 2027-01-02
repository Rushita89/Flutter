import 'package:flutter/material.dart';

// Top-level variables
int openCount = 0;

Map<String, String> savedProfile = {
  'name': 'Rushita',
  'college': 'ABC College',
  'phone': '9876543210',
};

class VolunteerScreen extends StatefulWidget {
  const VolunteerScreen({super.key});

  @override
  State<VolunteerScreen> createState() => _VolunteerScreenState();
}

class _VolunteerScreenState extends State<VolunteerScreen> {
  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController collegeController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  // Focus Nodes
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _collegeFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();

  String summary = '';
  String message = '';

  int tapCount = 0;

  // Initialize profile
  @override
  void initState() {
    super.initState();

    openCount++;

    nameController.text = savedProfile['name'] ?? '';
    collegeController.text = savedProfile['college'] ?? '';
    phoneController.text = savedProfile['phone'] ?? '';
  }

  // Show Summary
  void showSummary() {
    if (nameController.text.trim().isEmpty ||
        collegeController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      setState(() {
        message = 'Please fill all three fields';
        summary = '';
      });
    } else {
      setState(() {
        message = '';
        summary =
        '${nameController.text.trim()} – '
            '${collegeController.text.trim()} – '
            '${phoneController.text.trim()}';
      });
    }
  }

  // Clear Fields
  void clearFields() {
    nameController.clear();
    collegeController.clear();
    phoneController.clear();

    setState(() {
      summary = '';
      message = '';
    });

    _nameFocus.requestFocus();
  }

  // Increase Tap Counter
  void increaseTapCount() {
    setState(() {
      tapCount++;
    });
  }

  // Save Profile
  void saveProfile() {
    savedProfile['name'] = nameController.text;
    savedProfile['college'] = collegeController.text;
    savedProfile['phone'] = phoneController.text;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile saved successfully!'),
      ),
    );
  }

  // Dispose resources
  @override
  void dispose() {
    nameController.dispose();
    collegeController.dispose();
    phoneController.dispose();

    _nameFocus.dispose();
    _collegeFocus.dispose();
    _phoneFocus.dispose();

    print('VolunteerScreen disposed');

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
        child: SingleChildScrollView(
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

              const SizedBox(height: 20),

              // Form Open Count
              Text(
                'Form opened $openCount time(s)',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 20),

              // Name Field
              TextField(
                controller: nameController,
                focusNode: _nameFocus,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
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
                  FocusScope.of(context).unfocus();
                  showSummary();
                },
                decoration: const InputDecoration(
                  labelText: 'Phone',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Show Summary Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: showSummary,
                  child: const Text('Show Summary'),
                ),
              ),

              const SizedBox(height: 10),

              // Save Profile Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: saveProfile,
                  child: const Text('Save Profile'),
                ),
              ),

              const SizedBox(height: 10),

              // Clear Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: clearFields,
                  child: const Text('Clear'),
                ),
              ),

              const SizedBox(height: 20),

              // Tap Counter Button
              ElevatedButton(
                onPressed: increaseTapCount,
                child: const Text('Tap counter'),
              ),

              const SizedBox(height: 10),

              Text(
                'Button tapped $tapCount time(s)',
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 15),

              // Error Message
              if (message.isNotEmpty)
                Text(
                  message,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                  ),
                ),

              // Summary
              if (summary.isNotEmpty)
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
      ),
    );
  }
}
