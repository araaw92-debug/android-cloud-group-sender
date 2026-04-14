import 'package:autoreply/features/home/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BulkSenderApp());
}

class BulkSenderApp extends StatelessWidget {
  const BulkSenderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BulkSender',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4A90D9),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
