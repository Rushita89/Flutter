import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/filter_provider.dart';
import '../constants/app_spacing.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final filterProvider = context.watch<FilterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(kPagePadding),
        child: Column(
          children: [
            const SizedBox(height: kGap),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Veg only menu'),
              value: filterProvider.vegOnly,
              onChanged: (value) {
                context.read<FilterProvider>().setVegOnly(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
