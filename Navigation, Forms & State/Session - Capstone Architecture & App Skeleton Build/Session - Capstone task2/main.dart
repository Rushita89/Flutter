<p>Configure named routes in 'fest_hub'. Create `lib/app_routes.dart` with constants for '/splash', '/login' and '/dashboard' and a 
routes map and set `initialRoute` to the splash route. Splash gets a 'Get Started' button to Login and Login gets a 'Login' button to 
Dashboard, both using `pushNamed` with the constants. Hint: `initialRoute` must match a key in `routes` exactly, including the leading 
slash.</p>

// Fest Name: Vibrance College Fest
// Screens: SplashScreen, LoginScreen, DashboardScreen

import 'package:flutter/material.dart';
import 'app_routes.dart';

void main() {
  runApp(const FestHubApp());
}

class FestHubApp extends StatelessWidget {
  const FestHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vibrance College Fest',

      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,

      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
    );
  }
}
