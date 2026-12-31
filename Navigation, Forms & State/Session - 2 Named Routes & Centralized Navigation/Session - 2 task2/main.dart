<p>Refactor 'fest_explorer' from direct screen calls to named routes. Register '/', '/events', '/event_details', '/venue' and '/help_desk' 
in `MaterialApp(routes: {...})` and replace every `Navigator.push` that uses `MaterialPageRoute` with `Navigator.pushNamed`. Keep 
`Navigator.pop` for going back. Hint: When `routes` contains '/', remove the `home:` property from MaterialApp, otherwise Flutter throws an 
assertion error.</p>

import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/events_screen.dart';
import 'screens/event_details_screen.dart';
import 'screens/venue_screen.dart';
import 'screens/help_desk_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Explorer',

      // Named routes
      routes: {
        '/': (context) => const HomeScreen(),
        '/events': (context) => const EventsScreen(),
        '/event_details': (context) => const EventDetailsScreen(),
        '/venue': (context) => const VenueScreen(),
        '/help_desk': (context) => const HelpDeskScreen(),
      },
    );
  }
}
