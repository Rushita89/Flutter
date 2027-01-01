<p>Make EventDetailsScreen safe when no data arrives. Add a button 'Test: No Event' on HomeScreen that opens '/event_details' with no 
arguments; the screen must show 'No event selected' and a Back button instead of crashing. Test with that button and with two real events, 
then submit 'fest_explorer'. Hint: `arguments as Event?` gives null instead of an error. Constraint: Use an `if` check on null; do not use 
try/catch.</p>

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
