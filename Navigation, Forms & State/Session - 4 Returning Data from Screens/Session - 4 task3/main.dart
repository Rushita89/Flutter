<p>Continue 'fest_explorer' (the version with named routes and Event arguments). Add a PassTypeScreen registered as '/pass_type' with three 
ElevatedButtons: 'General', 'Workshop' and 'All-Access'. Add a 'Choose Pass' button on EventDetailsScreen that opens it with `await 
Navigator.pushNamed<String>(...)`, then shows 'Pass chosen: <label>'. Each button returns its label with `Navigator.pop(context, label)`. 
Hint: EventDetailsScreen must become a StatefulWidget; after the await, check `if (!mounted) return;` before `setState`. If you missed the 
earlier sessions, first build Home, Events and Details screens with named routes.</p>

import 'package:flutter/material.dart';
import 'app_routes.dart';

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
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}
