<p>Create a new Flutter project named 'fest_hub', the skeleton of your own fictional college-fest app. Inside `lib/` make the folders 
`screens/`, `widgets/`, `models/` and `providers/` and put `splash_screen.dart`, `login_screen.dart` and `dashboard_screen.dart` in 
`screens/`. Each shows its screen name, an Icon and your fest's name. Start 'main.dart' with a comment naming your fest and its three 
screens. Constraint: Splash and Dashboard are StatelessWidgets; Login is a StatefulWidget.</p>

// Fest Name: Vibrance College Fest
// Screens: SplashScreen, LoginScreen, DashboardScreen

import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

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
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const SplashScreen(),
    );
  }
}
