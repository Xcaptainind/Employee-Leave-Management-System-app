import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_leave_app/widgets/leave_status_card.dart';

// This was the file that had the completely wrong code.
// This is the correct code for the LeaveHistoryScreen.

class LeaveHistoryScreen extends StatelessWidget {
  const LeaveHistoryScreen({super.key});

  // Mock data for the list - NOW WITH MORE DATA!
  static const mockHistory = [
    LeaveStatusCard(
        leaveType: "Annual Leave",
        dates: "Oct 28 - Oct 30, 2025",
        status: LeaveStatus.approved),
    LeaveStatusCard(
        leaveType: "Sick Leave",
        dates: "Oct 22, 2025",
        status: LeaveStatus.pending),
    LeaveStatusCard(
        leaveType: "Unpaid Leave",
        dates: "Sep 15, 2025",
        status: LeaveStatus.rejected),
    LeaveStatusCard(
        leaveType: "Annual Leave",
        dates: "Aug 01 - Aug 05, 2025",
        status: LeaveStatus.approved),
    // --- ADDED NEW MOCK DATA ---
    LeaveStatusCard(
        leaveType: "Sick Leave",
        dates: "Jul 21, 2025",
        status: LeaveStatus.approved),
    LeaveStatusCard(
        leaveType: "Maternity",
        dates: "Jul 01 - Sep 30, 2025",
        status: LeaveStatus.approved),
    LeaveStatusCard(
        leaveType: "Annual Leave",
        dates: "Jun 12, 2025",
        status: LeaveStatus.rejected),
    // --- END OF NEW DATA ---
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Leave History"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockHistory.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            // Apply a staggered list animation
            child: mockHistory[index].animate().fadeIn(
                delay: (100 * index).ms,
                duration: 400.ms
            ).slideX(begin: 0.5),
          );
        },
      ),
    );
  }
}


