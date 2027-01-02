<p>Build a Flutter project named 'fest_volunteer' with a VolunteerScreen for your fictional fest. It has three `TextField`s (Name, College,
Phone), each with its own `TextEditingController` and a 'Show Summary' button that displays 'Name – College – Phone' in a Text widget 
below, built from each controller's `.text`. Hint: Create the controllers as fields of the State class of a StatefulWidget, and call 
`setState` when you show the summary.</p>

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
