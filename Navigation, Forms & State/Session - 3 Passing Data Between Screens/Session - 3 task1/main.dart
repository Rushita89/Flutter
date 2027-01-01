<p>Create `lib/models/event.dart` with a class `Event` (final fields `title`, `date`, `venue`, `fee` as an int in ₹) and show four of your 
own fictional events on EventsScreen in 'fest_explorer'. Use one reusable `EventCard` widget in `lib/widgets/event_card.dart` with a 'View 
Details' button; use a fee between ₹0 and ₹500 and a venue in a city such as Surat or Pune. Hint: Inside `children` you can write `for 
(final e in events) EventCard(event: e)`. Constraint: Use Column, not ListView.</p>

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
