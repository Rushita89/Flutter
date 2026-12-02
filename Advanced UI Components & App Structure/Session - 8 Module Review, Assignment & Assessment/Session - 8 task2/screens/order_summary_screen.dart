import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../widgets/app_drawer.dart';

class OrderSummaryScreen extends StatelessWidget {
  final Function(int) onTabSelected;

  const OrderSummaryScreen({
    super.key,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('My Orders'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(kPagePadding),
        child: const Center(
          child: Text(
            'My Orders Screen',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
