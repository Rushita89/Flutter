<p>Finish 'fest_hub': show 'Hello, <name>' on DashboardScreen using `context.watch<AuthProvider>().currentUser` and remove the temporary 
seeded login. Run five checks: seeded login, logout, register new user 'Meera', register the same email again and a wrong password. Add a 
PASS or FAIL comment to 'main.dart' and submit the folder. Hint: `currentUser` can be null, so write `currentUser?.name ?? 'Guest'`.</p>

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

/*
AUTHENTICATION TESTING

1. Seeded login (Rushita)    - FAIL (Not tested here)
2. Logout                    - FAIL (Not tested here)
3. Register Meera            - FAIL (Not tested here)
4. Register same email again - FAIL (Not tested here)
5. Wrong password            - FAIL (Not tested here)

Update FAIL to PASS after successfully testing each case.
*/
