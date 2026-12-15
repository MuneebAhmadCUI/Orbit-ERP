import 'package:flutter/material.dart';
import 'package:erp_mobile/utils/app_colors.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  bool _isCheckedIn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    _isCheckedIn ? '04:12:45' : 'Not Checked In',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: _isCheckedIn ? AppColors.primary : AppColors.muted),
                  ),
                  const SizedBox(height: 8),
                  const Text('Working hours today', style: TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 24),
                  GestureDetector(
                    onTap: () => setState(() => _isCheckedIn = !_isCheckedIn),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 140,
                      width: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isCheckedIn ? Colors.red.shade100 : AppColors.pale,
                        border: Border.all(color: _isCheckedIn ? Colors.red : AppColors.primary, width: 4),
                        boxShadow: [
                          BoxShadow(color: (_isCheckedIn ? Colors.red : AppColors.primary).withAlpha(76), blurRadius: 20, spreadRadius: 5)
                        ]
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        _isCheckedIn ? Icons.stop_rounded : Icons.fingerprint_rounded,
                        size: 64,
                        color: _isCheckedIn ? Colors.red : AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    _isCheckedIn ? 'Tap to Check Out' : 'Tap to Check In',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Attendance History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.dark)),
          const SizedBox(height: 12),
          ...List.generate(5, (index) {
            final days = ['Today', 'Yesterday', 'Mon, Oct 12', 'Fri, Oct 09', 'Thu, Oct 08'];
            final statuses = ['Present', 'Present', 'Late', 'Absent', 'Present'];
            final colors = [Colors.green, Colors.green, Colors.orange, Colors.red, Colors.green];

            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 12,
                  backgroundColor: colors[index],
                ),
                title: Text(days[index], style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: Text(statuses[index], style: TextStyle(fontWeight: FontWeight.bold, color: colors[index])),
              ),
            );
          }),
        ],
      ),
    );
  }
}