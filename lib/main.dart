import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/auth_gate.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const CalmoApp());
}

class CalmoApp extends StatelessWidget {
  const CalmoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calmo',
      debugShowCheckedModeBanner: false,
      theme: CalmoTheme.lightTheme,
      home: const AuthGate(),
    );
  }
}
