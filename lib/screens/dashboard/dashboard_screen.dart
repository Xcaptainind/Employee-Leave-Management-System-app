import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_leave_app/screens/calendar/leave_calendar_screen.dart';
import 'package:flutter_leave_app/screens/history/leave_history_screen.dart';
import 'package:flutter_leave_app/screens/home/home_screen.dart';
import 'package:flutter_leave_app/screens/profile/profile_screen.dart';
import 'package:flutter_leave_app/screens/team/team_view_screen.dart'; // Placeholder

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  // List of screens for the bottom navigation
  final List<Widget> _screens = [
    const HomeScreen(),
    const LeaveCalendarScreen(),
    const LeaveHistoryScreen(),
    const TeamViewScreen(), // Placeholder
    const ProfileScreen(), // Placeholder
  ];

  @override
  Widget build(BuildContext context) {
    // This is the admin flag. You'd get this from your user model.
    const bool isAdmin = true;

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          // Use a fade transition between screens
          return FadeTransition(opacity: animation, child: child);
        },
        child: _screens[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: "Home",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_rounded),
            label: "Calendar",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.history_rounded),
            label: "History",
          ),
          if (isAdmin) // Conditionally show Team View for admins
            const BottomNavigationBarItem(
              icon: Icon(Icons.people_alt_rounded),
              label: "Team",
            ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: "Profile",
          ),
        ],
      ).animate().slideY(
          begin: 1,
          delay: 300.ms,
          duration: 500.ms,
          curve: Curves.easeOut), // Animate the nav bar sliding in
    );
  }
}
