<p>Centralize route management in 'fest_explorer'. Create `lib/app_routes.dart` with a class `AppRoutes` that holds one `static const 
String` per route name (for example `AppRoutes.events`) and a `static final Map<String, WidgetBuilder> routes`. MaterialApp must use 
`routes: AppRoutes.routes` and every `pushNamed` call must use a constant. Constraint: No route string such as '/events' may appear in any 
screen file.</p>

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
      routes: AppRoutes.routes,
    );
  }
}
