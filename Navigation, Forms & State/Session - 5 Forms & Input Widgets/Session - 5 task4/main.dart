<p>Finish 'fest_forms': give both TextFormFields an `onSaved` that stores their value in `String` fields `_email` and `_password`. The 
Login button must call `_formKey.currentState!.save()` and then show 'Logged in as <email>' and 'Password length: N' under the button. Test 
with two different emails, a 6-character password and a 10-character password, then submit the folder. Constraint: Never show the password 
text itself.</p>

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
