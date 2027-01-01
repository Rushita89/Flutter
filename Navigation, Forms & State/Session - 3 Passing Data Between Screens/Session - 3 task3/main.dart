<p>Add a 'Register' button on EventDetailsScreen that opens a new RegisterScreen ('/register') with a Map as arguments, using the keys 
'title' and 'fee'. RegisterScreen must show 'Registering for <title>' and 'Amount to pay: ₹<fee>'. Hint: Cast with `as Map<String, 
dynamic>`, then use `args['fee'] as int`. Constraint: Send the Map, not the whole Event object.</p>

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
