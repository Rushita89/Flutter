<p>Finish 'fest_forms': after a successful Register press, show a green Text 'Registered: <name>, <phone>' and add a 'Clear form' 
OutlinedButton that calls `_formKey.currentState!.reset()` and hides the message. Test with all fields empty (three error messages 
appear) and with valid data, then submit the folder. Constraint: Give feedback with Text widgets only; no dialogs or SnackBars.</p>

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
