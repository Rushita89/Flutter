<p>Update the RegisterScreen ('/register') of 'fest_explorer' to show 'Confirm registration for <title> – ₹<total>?' with 'Confirm' and 
'Cancel' buttons that return true or false. Send title and total from EventDetailsScreen as a Map argument and show 'Registration 
confirmed', 'Registration cancelled' or, when the back arrow returns null, 'Registration pending'. Test all three outcomes, then submit the 
'fest_explorer' folder. Hint: `Navigator.pushNamed<bool>` gives a `bool?`.</p>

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
