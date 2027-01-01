<p>Add a plain `TextField` (not a TextFormField) labelled 'Volunteer code (optional)' below the Form in 'fest_forms'. Use its `onChanged` 
to show live text 'Code length: N' under it. Test by typing 'FEST27' and then deleting two characters. Hint: `onChanged` gives the 
current text; store `value.length` inside `setState`.</p>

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
