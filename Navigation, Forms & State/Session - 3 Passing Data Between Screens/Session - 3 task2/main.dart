<p>Make 'View Details' send the tapped Event: call `Navigator.pushNamed(context, AppRoutes.eventDetails, arguments: event)`. In 
EventDetailsScreen read it with `ModalRoute.of(context)!.settings.arguments as Event` and show title, date, venue and the fee as 'Free' 
when it is 0, otherwise '₹250' style. Test with the first and the fourth event. Hint: Read the arguments inside `build`, where `context` is 
ready.</p>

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
