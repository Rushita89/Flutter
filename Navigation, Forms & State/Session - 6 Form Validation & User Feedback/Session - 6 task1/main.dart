<p>Continue 'fest_forms' by adding an EventRegistrationScreen, opened from a 'Register for an event' TextButton on LoginScreen. Its Form 
has Full name, Email and Phone `TextFormField`s. The name validator returns 'Name must be at least 3 characters' when the trimmed text is 
shorter than 3, otherwise null. A 'Register' button calls `validate()` and shows 'Registration accepted' only when it returns true. Hint: 
If you missed the last session, first build one screen with a Form and a button.</p>

import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Forms',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const LoginScreen(),
    );
  }
}
