
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/nav_provider.dart';
import 'menu_screen.dart';
import 'category_screen.dart';
import 'order_summary_screen.dart';
import 'profile_screen.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<NavProvider>();

    void changeTab(int index) {
      context.read<NavProvider>().changeTab(index);
    }

    final List<Widget> screens = [
      MenuScreen(onTabSelected: changeTab),
      CategoryScreen(onTabSelected: changeTab),
      OrderSummaryScreen(onTabSelected: changeTab),
      ProfileScreen(onTabSelected: changeTab),
    ];

    return Scaffold(
      body: IndexedStack(
        index: navProvider.selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: navProvider.selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        showUnselectedLabels: true,
        onTap: (index) {
          context.read<NavProvider>().changeTab(index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'My Order',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
