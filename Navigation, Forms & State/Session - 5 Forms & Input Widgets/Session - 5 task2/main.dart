<p>Add a show/hide toggle to the Password field in 'fest_forms': a suffix `IconButton` that switches between `Icons.visibility` and 
`Icons.visibility_off` and flips `obscureText` with `setState`. The password must start hidden. Constraint: Use one `bool` named 
`_hidePassword`; do not create a second password field.</p>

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
