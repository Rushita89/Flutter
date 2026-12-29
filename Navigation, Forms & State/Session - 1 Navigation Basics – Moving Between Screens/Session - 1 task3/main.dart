<p>Finish 'fest_explorer' by adding a HelpDeskScreen opened from HomeScreen, then test every path: Home to Help Desk and back and Home to 
Events to Details to Venue and back one level at a time. At the end of 'main.dart', write a comment listing each tested path with PASS or 
FAIL. Hint: A black screen after pressing Back means that button called `Navigator.push` instead of `Navigator.pop`.</p>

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

/*
TESTED NAVIGATION PATHS:

1. HomeScreen -> HelpDeskScreen : PASS
2. HelpDeskScreen -> HomeScreen : PASS

3. HomeScreen -> EventsScreen : PASS
4. EventsScreen -> EventDetailsScreen : PASS
5. EventDetailsScreen -> VenueScreen : PASS

6. VenueScreen -> EventDetailsScreen : PASS
7. EventDetailsScreen -> EventsScreen : PASS
8. EventsScreen -> HomeScreen : PASS

All Back buttons use Navigator.pop().
*/
