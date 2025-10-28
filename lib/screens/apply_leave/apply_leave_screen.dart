import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_leave_app/utils/theme.dart';
import 'package:intl/intl.dart'; // <-- CORRECTED IMPORT

class ApplyLeaveScreen extends StatefulWidget {
  const ApplyLeaveScreen({super.key});

  @override
  State<ApplyLeaveScreen> createState() => _ApplyLeaveScreenState();
}

class _ApplyLeaveScreenState extends State<ApplyLeaveScreen> {
  String _leaveType = "Annual Leave";
  DateTimeRange? _selectedDateRange;
  final _reasonController = TextEditingController();

  void _pickDateRange() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        // Theme the date picker
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textDark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (range != null) {
      setState(() {
        _selectedDateRange = range;
      });
    }
  }

  String _formatDateRange() {
    if (_selectedDateRange == null) {
      return "Select dates";
    }
    final start = DateFormat.yMMMd().format(_selectedDateRange!.start);
    final end = DateFormat.yMMMd().format(_selectedDateRange!.end);
    return "$start - $end";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Apply for Leave"),
      ),
      // Use the same Hero tag as the FAB
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'apply-leave-fab',
        onPressed: () {
          // TODO: Submit leave request
          Navigator.of(context).pop();
        },
        label: const Text("Submit Request"),
        icon: const Icon(Icons.send_rounded),
      ).animate().fadeIn(delay: 1000.ms),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Leave Type Dropdown
            _buildDropdown(),
            const SizedBox(height: 24),
            // Date Range Picker
            _buildDatePicker(),
            const SizedBox(height: 24),
            // Reason TextField
            _buildReasonField(),
          ],
        ).animate().slideY(
            begin: 0.3,
            delay: 200.ms,
            duration: 600.ms,
            curve: Curves.easeOut), // Animate the whole form
      ),
    );
  }

  Widget _buildDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Leave Type",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _leaveType,
          decoration: const InputDecoration(),
          items: ["Annual Leave", "Sick Leave", "Unpaid Leave", "Maternity"]
              .map((type) => DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  ))
              .toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _leaveType = value;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Dates",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _pickDateRange,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDateRange(),
                  style: const TextStyle(
                      fontSize: 16, color: AppColors.textDark),
                ),
                const Icon(Icons.calendar_month_rounded,
                    color: AppColors.primary),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReasonField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Reason (Optional)",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
        const SizedBox(height: 8),
        TextField(
          controller: _reasonController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: "Enter a brief reason for your leave...",
          ),
        ),
      ],
    );
  }
}

