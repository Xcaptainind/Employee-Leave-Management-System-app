import 'package:flutter/material.dart';
import 'package:flutter_leave_app/utils/theme.dart';

// Enum to manage status
enum LeaveStatus { pending, approved, rejected }

class LeaveStatusCard extends StatelessWidget {
  final String leaveType;
  final String dates;
  final LeaveStatus status;

  const LeaveStatusCard({
    super.key,
    required this.leaveType,
    required this.dates,
    required this.status,
  });

  // Helper to get color and text from status
  (Color, String) _getStatusDetails(LeaveStatus status) {
    switch (status) {
      case LeaveStatus.approved:
        return (AppColors.approved, "Approved");
      case LeaveStatus.pending:
        return (AppColors.pending, "Pending");
      case LeaveStatus.rejected:
        return (AppColors.rejected, "Rejected");
    }
  }

  @override
  Widget build(BuildContext context) {
    final (statusColor, statusText) = _getStatusDetails(status);

    return Card(
      child: InkWell(
        onTap: () {
          // TODO: Show leave details dialog
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  status == LeaveStatus.approved
                      ? Icons.check_circle_outline
                      : status == LeaveStatus.pending
                          ? Icons.hourglass_empty_rounded
                          : Icons.cancel_outlined,
                  color: statusColor,
                ),
              ),
              const SizedBox(width: 16),
              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      leaveType,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dates,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textLight,
                      ),
                    ),
                  ],
                ),
              ),
              // Status Tag
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
