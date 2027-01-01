<p>Add an email validator to EventRegistrationScreen: return 'Enter a valid email' unless the text has an '@' and a '.' somewhere after it.
Turn on live feedback with `autovalidateMode: AutovalidateMode.onUserInteraction` on the Form. Test with 'riya.mehta', 'riya@college' and 
'riya@college.edu'; only the last must pass. Hint: `indexOf` and `lastIndexOf` return -1 when the character is missing.</p>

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
