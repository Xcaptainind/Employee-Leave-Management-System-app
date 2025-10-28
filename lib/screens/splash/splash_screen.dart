import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_leave_app/main.dart';
import 'package:flutter_leave_app/utils/theme.dart'; // <-- ADDED IMPORT
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    // Wait for 3 seconds for the animation to play
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    // Check auth state
    final authService = Provider.of<MockAuthService>(context, listen: false);

    // Navigate to Login or Dashboard
    if (authService.isLoggedIn) {
      Navigator.of(context).pushReplacementNamed('/dashboard');
    } else {
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Your logo here, e.g., an Icon or Image
            Icon( // <-- REMOVED const
              Icons.beach_access,
              size: 100,
              color: AppColors.primary,
            )
                .animate()
                .fadeIn(duration: 1200.ms)
                .scale(
                  delay: 200.ms,
                  duration: 1000.ms,
                  curve: Curves.elasticOut,
                )
                .then() // Chain animations
                .shimmer(duration: 1500.ms),

            const SizedBox(height: 24),

            Text( // <-- REMOVED const
              "LeaveFlow",
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            )
                .animate()
                .fadeIn(delay: 500.ms, duration: 1000.ms)
                .slideY(begin: 1, curve: Curves.easeOut),
          ],
        ),
      ),
    );
  }
}

