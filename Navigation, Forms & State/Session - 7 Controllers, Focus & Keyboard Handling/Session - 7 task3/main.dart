<p>Match the keyboard to each field in 'fest_volunteer': Name uses `TextInputType.name` with `textCapitalization: TextCapitalization.
words`, College uses `TextInputType.text` and Phone uses `TextInputType.phone`. When Phone is submitted, close the keyboard with 
`FocusScope.of(context).unfocus()` and show the summary automatically. Hint: Move the summary code into one method so the button and 
Phone can both call it.</p>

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
