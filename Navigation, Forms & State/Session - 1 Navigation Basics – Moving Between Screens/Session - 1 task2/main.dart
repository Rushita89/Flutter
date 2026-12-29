<p>Extend 'fest_explorer' so the navigation stack goes four screens deep: Home, Events, a new EventDetailsScreen opened by a 'Details' 
button on EventsScreen and a new VenueScreen opened from EventDetailsScreen. Each of the three inner screens needs a 'Back' button that 
pops exactly one level and the AppBar arrow must do the same. Constraint: Details and Venue show fixed text only; do not pass any data 
yet.</p>

import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}  
