import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_leave_app/screens/apply_leave/apply_leave_screen.dart';
import 'package:flutter_leave_app/utils/theme.dart';
import 'package:flutter_leave_app/widgets/leave_status_card.dart'; // We'll create this

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              // TODO: Navigate to Notifications Screen
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const ApplyLeaveScreen(),
          ));
        },
        // This Hero tag creates a cool animation between FAB and the new screen
        heroTag: 'apply-leave-fab',
        child: const Icon(Icons.add),
      ).animate().scale(delay: 500.ms), // Animate the FAB
      
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Animated Welcome Header
              const Text(
                "Welcome, Alex!", // TODO: Replace with dynamic user name
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2),

              const SizedBox(height: 24),

              // Animated Stats Cards
              _buildStatsSection()
                  .animate()
                  .fadeIn(delay: 500.ms)
                  .slideY(begin: 0.5),

              const SizedBox(height: 32),

              const Text(
                "Recent Activity",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ).animate().fadeIn(delay: 700.ms),

              const SizedBox(height: 16),

              // Animated List of recent leaves
              // In a real app, this would be a ListView.builder
              const LeaveStatusCard(
                leaveType: "Annual Leave",
                dates: "Oct 28 - Oct 30, 2025",
                status: LeaveStatus.approved,
              ).animate().fadeIn(delay: 900.ms).slideX(),
              const LeaveStatusCard(
                leaveType: "Sick Leave",
                dates: "Oct 22, 2025",
                status: LeaveStatus.pending,
              ).animate().fadeIn(delay: 1100.ms).slideX(),
            ],
          ),
        ),
      ),
    );
  }

  // Helper for the stats section
  Widget _buildStatsSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard("Remaining", 12, AppColors.primary),
        _buildStatCard("Taken", 4, AppColors.secondary),
        _buildStatCard("Pending", 1, AppColors.pending),
      ],
    );
  }

  // Helper for a single stat card
  Widget _buildStatCard(String title, int days, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // This animates the number counting up
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: days.toDouble()),
                duration: const Duration(milliseconds: 1000),
                builder: (context, value, child) {
                  return Text(
                    value.toInt().toString(),
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  );
                },
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
