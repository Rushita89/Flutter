<p>Build a Flutter project named 'fest_forms' with a LoginScreen for a fictional fest portal. Use a `Form` with a `GlobalKey<FormState>` 
and two `TextFormField` widgets: Email (`TextInputType.emailAddress`) and Password (`obscureText: true`). Give each an `InputDecoration` 
with `labelText`, a `prefixIcon` and `OutlineInputBorder` and add a 'Login' ElevatedButton 16 pixels below. Hint: Create the key as a field 
of the State class of a StatefulWidget so it survives rebuilds.</p>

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
