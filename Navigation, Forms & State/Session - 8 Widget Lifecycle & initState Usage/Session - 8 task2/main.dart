<p>Add a HomeScreen as the first screen of 'fest_volunteer', with a 'Volunteer Sign-up' button that opens VolunteerScreen. Add a 
`dispose()` method to the State that calls `dispose()` on all three controllers and all three focus nodes, prints 'VolunteerScreen 
disposed' and ends with `super.dispose()`. Pressing Back must print the message once in the Debug Console. Hint: `dispose` runs only 
when the screen leaves the tree, so you must navigate away.</p>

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
