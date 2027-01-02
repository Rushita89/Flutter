<p>Create `lib/app_theme.dart` that returns a `ThemeData` using `ColorScheme.fromSeed(seedColor: ...)` in your fest's colour, an 
`appBarTheme` and an `elevatedButtonTheme` with rounded 12-pixel corners. Apply it through `MaterialApp(theme: ...)` in 'fest_hub'. Hint: 
Use `ElevatedButtonThemeData(style: ElevatedButton.styleFrom(...))`. Constraint: No screen may set its own colours or button styles; 
everything comes from the theme.</p>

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
