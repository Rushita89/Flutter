<p>Build a Flutter project named 'fest_explorer' for a fictional college fest of your choice. Create a HomeScreen showing the fest name and 
an ElevatedButton 'See Events' and an EventsScreen with an AppBar titled 'Events' and a 'Back to Home' button. Open EventsScreen with 
`Navigator.push` and `MaterialPageRoute` and return with `Navigator.pop`. Constraint: Use only `Navigator.push` and `Navigator.pop`; show 
fixed text and do not pass any data between screens.</p>

import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Explorer',
      home: const HomeScreen(),
    );
  }
}  
