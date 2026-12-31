import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/events_screen.dart';
import 'screens/event_details_screen.dart';
import 'screens/venue_screen.dart';
import 'screens/help_desk_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/sponsors_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String events = '/events';
  static const String details = '/details';
  static const String venue = '/venue';
  static const String helpDesk = '/helpdesk';
  static const String schedule = '/schedule';
  static const String sponsors = '/sponsors';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    events: (context) => const EventsScreen(),
    details: (context) => const EventDetailsScreen(),
    venue: (context) => const VenueScreen(),
    helpDesk: (context) => const HelpDeskScreen(),
    schedule: (context) => const ScheduleScreen(),
    sponsors: (context) => const SponsorsScreen(),
  };
}