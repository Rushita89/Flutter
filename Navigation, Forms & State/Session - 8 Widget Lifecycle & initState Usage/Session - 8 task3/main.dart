<p>Show how often `initState` runs in 'fest_volunteer'. Keep a top-level `int openCount = 0`, add 1 to it inside `initState()` and show 
'Form opened N time(s)' on the screen. Add a 'Tap counter' button that increases a separate counter with `setState`. Open the form three 
times and tap five times: the form count must read 3 and not change during taps.</p>

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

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
      home: const HomeScreen(),
    );
  }
}
