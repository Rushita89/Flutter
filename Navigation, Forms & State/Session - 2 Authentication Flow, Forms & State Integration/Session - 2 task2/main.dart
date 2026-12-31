<p>Replace the placeholder Login in 'fest_hub' with a validated form: Email must contain '@' and '.', and Password needs at least 6 
characters. Create both controllers in `initState` and dispose them in `dispose`. On a valid submit call `AuthProvider.login`; wrong 
credentials show 'Incorrect email or password' in red. Test the seeded user, a wrong password, '12345' and 'riya.mail'. Constraint: Do not 
call Navigator after login; let AuthGate switch the screen.</p>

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
