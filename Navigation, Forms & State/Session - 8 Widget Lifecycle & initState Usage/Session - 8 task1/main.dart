<p>Continue 'fest_volunteer'. Create a top-level `Map<String, String> savedProfile` with fictional values for 'name', 'college' and 
'phone' and fill the three controllers from it inside `initState()`, calling `super.initState()` first. Run the app; the three fields 
must start pre-filled. Hint: A Map lookup is nullable, so write `savedProfile['name'] ?? ''`. If you missed the last session, first 
build a StatefulWidget with three TextEditingControllers.</p>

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
