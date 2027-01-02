<p>Finish 'fest_volunteer' with a 'Clear' OutlinedButton that calls `.clear()` on all three controllers, removes the summary and moves 
focus back to the Name field. 'Show Summary' must say 'Please fill all three fields' when any controller's trimmed text is empty. Test 
with all filled, College empty, all empty, then Clear and submit the folder. Constraint: Check with `controller.text.trim().isEmpty`; do 
not use a Form validator.</p>

import 'package:flutter/material.dart';
import 'screens/volunteer_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Volunteer',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const VolunteerScreen(),
    );
  }
}
