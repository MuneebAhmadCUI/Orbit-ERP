import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:erp_mobile/utils/app_colors.dart';
import 'package:erp_mobile/views/human_resources/staff_directory_screen.dart';
import 'package:erp_mobile/views/human_resources/leave_management_screen.dart';
import 'package:erp_mobile/views/human_resources/attendance_screen.dart';
import 'package:erp_mobile/views/human_resources/payroll_screen.dart';
import 'package:erp_mobile/views/human_resources/recruitment_screen.dart';

class HumanResourcesScreen extends StatelessWidget {
  const HumanResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Human Resources')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HrModuleCard(
            title: 'Staff & Faculty Directory',
            subtitle: 'Manage university employees and staff profiles',
            icon: Icons.people_outline_rounded,
            onTap: () => Get.to(() => const StaffDirectoryScreen()),
          ),
          const SizedBox(height: 12),
          _HrModuleCard(
            title: 'Leave Management',
            subtitle: 'Apply for leaves and track leave balances',
            icon: Icons.calendar_month_outlined,
            onTap: () => Get.to(() => const LeaveManagementScreen()),
          ),
          const SizedBox(height: 12),
          _HrModuleCard(
            title: 'Attendance & Check-In',
            subtitle: 'Daily check-in/out and attendance history',
            icon: Icons.access_time_rounded,
            onTap: () => Get.to(() => const AttendanceScreen()),
          ),
          const SizedBox(height: 12),
          _HrModuleCard(
            title: 'Payroll & Payslips',
            subtitle: 'View monthly salary details and download slips',
            icon: Icons.account_balance_wallet_outlined,
            onTap: () => Get.to(() => const PayrollScreen()),
          ),
          const SizedBox(height: 12),
          _HrModuleCard(
            title: 'Recruitment',
            subtitle: 'Track job requisitions and candidate pipelines',
            icon: Icons.work_outline_rounded,
            onTap: () => Get.to(() => const RecruitmentScreen()),
          ),
        ],
      ),
    );
  }
}

class _HrModuleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _HrModuleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(32),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.pale,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(icon, color: AppColors.primary, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.dark)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.border),
            ],
          ),
        ),
      ),
    );
  }
}