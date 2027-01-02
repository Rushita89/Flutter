<p>Finish 'fest_volunteer' with a 'Save Profile' button that writes the three controller texts back into `savedProfile`, so a reopened 
form is pre-filled by `initState`. Test: change the name, press Save, go Back and reopen; then change it again without saving, go Back 
and reopen. The first saved name must appear. Submit the folder.</p>

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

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
      home: const HomeScreen(),
    );
  }
}
