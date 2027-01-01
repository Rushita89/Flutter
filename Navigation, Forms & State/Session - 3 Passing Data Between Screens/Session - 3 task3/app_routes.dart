import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/events_screen.dart';
import 'screens/event_details_screen.dart';
import 'screens/venue_screen.dart';
import 'screens/help_desk_screen.dart';
import 'screens/register_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String events = '/events';
  static const String eventDetails = '/event_details';
  static const String venue = '/venue';
  static const String helpDesk = '/help_desk';
  static const String register = '/register';

  static final Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    events: (context) => const EventsScreen(),
    eventDetails: (context) => const EventDetailsScreen(),
    venue: (context) => const VenueScreen(),
    helpDesk: (context) => const HelpDeskScreen(),
    register: (context) => const RegisterScreen(),
  };
}