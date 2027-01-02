<p>Make the keyboard's Next key move through the fields in 'fest_volunteer'. Give Name and College `textInputAction: TextInputAction.
next` and Phone `TextInputAction.done`, create one `FocusNode` per field and use `onSubmitted` to call `requestFocus()` on the next node. 
Test on the emulator keyboard by typing a full entry without touching the screen. Hint: `onSubmitted: (_) => _collegeFocus.requestFocus
()`.</p>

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
