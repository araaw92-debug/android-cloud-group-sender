import 'package:autoreply/data/local/contact_storage.dart';
import 'package:autoreply/data/local/template_storage.dart';
import 'package:autoreply/features/auth/google_auth/screens/google_sign_in_screen.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ContactStorage().load();
  await TemplateStorage().load();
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
      home: const GoogleSignInScreen(),
    );
  }
}
