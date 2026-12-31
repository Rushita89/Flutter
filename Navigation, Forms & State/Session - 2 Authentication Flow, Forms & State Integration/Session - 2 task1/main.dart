<p>Continue 'fest_hub'. Add the `provider` package, create `lib/models/app_user.dart` (name, email, password) and `lib/providers/
auth_provider.dart`: `AuthProvider` holds one seeded fictional user, `currentUser`, `isLoggedIn`, `login(email, password)` returning 
bool and `logout()`. Add an `AuthGate` route '/gate' that shows Login or Dashboard by `isLoggedIn`; Splash goes there. Temporarily make 
Login's button log in the seeded user and add a Logout action on Dashboard. Hint: If you missed the skeleton session, first build the 
three placeholder screens.</p>

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/auth_gate.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Hub',

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),
        '/gate': (context) => const AuthGate(),
      },
    );
  }
}
