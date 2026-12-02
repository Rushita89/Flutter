import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/filter_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final filterProvider = context.watch<FilterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.orange,
      ),
      body: SwitchListTile(
        title: const Text('Veg only menu'),
        value: filterProvider.vegOnly,
        onChanged: (value) {
          context.read<FilterProvider>().setVegOnly(value);
        },
      ),
    );
  }
}
