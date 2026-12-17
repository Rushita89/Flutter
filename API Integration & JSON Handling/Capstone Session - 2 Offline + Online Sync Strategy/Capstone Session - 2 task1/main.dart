import 'package:flutter/material.dart';
import 'notice_board_screen.dart';

void main() {
  runApp(const SocietyNoticeBoardApp());
}

class SocietyNoticeBoardApp extends StatelessWidget {
  const SocietyNoticeBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Society Notice Board',

      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),

      home: const NoticeBoardScreen(),
    );
  }
}
