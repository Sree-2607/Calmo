import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  Future<void> _continueAnonymously(BuildContext context) async {
    final authService = AuthService();

    try {
      await authService.signInAnonymously();

      // ✅ Async gap fix
      if (!context.mounted) return;

      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.self_improvement, size: 64),
            const SizedBox(height: 24),
            const Text(
              "You don’t need to be okay to be here.",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              "This app offers support, not therapy.",
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _continueAnonymously(context),
              child: const Text('Continue anonymously'),
            ),
          ],
        ),
      ),
    );
  }
}
