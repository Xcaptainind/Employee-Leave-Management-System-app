import 'package:flutter/material.dart';
import 'package:flutter_leave_app/utils/theme.dart';

class TeamViewScreen extends StatelessWidget {
  const TeamViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // This screen would only be visible to Admins
    return Scaffold(
      appBar: AppBar(
        title: const Text("Team Calendar"),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Icon(Icons.people_alt_rounded, size: 80, color: AppColors.textLight),
             SizedBox(height: 16),
             Text("Team View", style: TextStyle(fontSize: 24, color: AppColors.textLight)),
             Text("Admin-only view of team's schedule", style: TextStyle(color: AppColors.textLight)),
             SizedBox(height: 20),
             Text("TODO: Implement Team Calendar & Approval Workflow"),
          ],
        ),
      ),
    );
  }
}
