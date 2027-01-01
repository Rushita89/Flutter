<p>Upgrade PassTypeScreen in 'fest_explorer' to return a `PassChoice` object (a small class with `name` and `price`) instead of a String. 
Use prices General ₹100, Workshop ₹300 and All-Access ₹500. EventDetailsScreen must show 'Total: ₹X', the event fee plus the pass price; a 
free event with the Workshop pass must read ₹300. If you press the system back arrow without choosing, the earlier choice must stay. 
Constraint: Do not use a global variable to carry the result.</p>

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
