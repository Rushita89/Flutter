<p>Finish the 'fest_hub' shell. Create a reusable `SectionCard` widget in `lib/widgets/section_card.dart` taking `title` and `icon` and 
use it three times on DashboardScreen for 'Events', 'My Registrations' and 'Schedule'. Run Splash to Login to Dashboard and back with 
Back and add a PASS or FAIL comment at the end of 'main.dart'. Constraint: Use Column, Row and Card only; no ListView.</p>

// Fest Name: Vibrance College Fest
// Screens: SplashScreen, LoginScreen, DashboardScreen

import 'package:flutter/material.dart';
import 'app_routes.dart';
import 'app_theme.dart';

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
      theme: AppTheme.theme,
    );
  }
}

// PASS - Add this after successfully testing all navigation steps.
