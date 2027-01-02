<p>Ask the free version of ChatGPT to write a regular expression for a 10-digit Indian mobile number starting with 6, 7, 8 or 9. Use it 
in a `RegExp` inside the Phone validator, which returns 'Enter a valid 10-digit mobile number' when `hasMatch` is false. Test with 
made-up numbers: one starting with 9, one with 5, one with 9 digits and one with 11 digits. Hint: Write the pattern as a raw string 
`r'^...$'`. Constraint: Never type a real person's number.</p>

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
