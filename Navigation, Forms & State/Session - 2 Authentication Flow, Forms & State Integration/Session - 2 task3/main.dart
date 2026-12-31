<p>Add a RegisterScreen ('/register') opened from a 'New here? Register' TextButton on Login. It has Name, Email and Password fields 
with validators, `TextInputAction.next` focus moving and disposed focus nodes. Add `register` to AuthProvider: it returns an error text 
if the email exists, otherwise adds the user and logs in. Show the error under the form and on success call `Navigator.pop(context)` so 
AuthGate shows the Dashboard. Constraint: Keep users in the provider's list only.</p>

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/auth_gate.dart';
import 'screens/register_screen.dart';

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
        '/register': (context) => const RegisterScreen(),
      },
    );
  }
}
