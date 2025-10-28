import 'package:flutter/material.dart';
import 'package:flutter_leave_app/screens/auth/login_screen.dart';
import 'package:flutter_leave_app/screens/dashboard/dashboard_screen.dart';
import 'package:flutter_leave_app/screens/splash/splash_screen.dart';
import 'package:flutter_leave_app/utils/theme.dart';
import 'package:provider/provider.dart'; // Import provider

// A simple mock auth service to switch between login and home
class MockAuthService with ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}

void main() {
  runApp(
    // Wrap the app in a MultiProvider for state management
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MockAuthService()),
        // Add other providers here (e.S., LeaveService, UserService)
      ],
      child: const LeaveApp(),
    ),
  );
}

class LeaveApp extends StatelessWidget {
  const LeaveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leave Management',
      debugShowCheckedModeBanner: false,
      theme: appTheme, // Use the custom theme
      
      // Define the routes for navigation
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        // Add other routes here
        // '/apply': (context) => const ApplyLeaveScreen(),
        // '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
