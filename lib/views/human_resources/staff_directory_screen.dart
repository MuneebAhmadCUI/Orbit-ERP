import 'package:flutter/material.dart';
import 'package:erp_mobile/utils/app_colors.dart';

class StaffDirectoryScreen extends StatelessWidget {
  const StaffDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final staff = [
      {'name': 'Dr. Alan Turing', 'dept': 'Computer Science', 'role': 'Professor', 'status': 'Active', 'email': 'alan@university.edu'},
      {'name': 'Marie Curie', 'dept': 'Physics', 'role': 'Head of Dept', 'status': 'On Leave', 'email': 'marie@university.edu'},
      {'name': 'Ada Lovelace', 'dept': 'Mathematics', 'role': 'Lecturer', 'status': 'Active', 'email': 'ada@university.edu'},
      {'name': 'John Doe', 'dept': 'Administration', 'role': 'Registrar', 'status': 'Suspended', 'email': 'john@university.edu'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Staff Directory')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search staff by name or dept...',
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: staff.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final s = staff[index];
                final statusColor = s['status'] == 'Active' ? Colors.green : (s['status'] == 'On Leave' ? Colors.orange : Colors.red);

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.pale,
                          child: Text(s['name']!.substring(0, 1), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              Text('${s['role']} • ${s['dept']}', style: const TextStyle(color: AppColors.muted, fontSize: 13)),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: statusColor.withAlpha(25),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: statusColor.withAlpha(127)),
                                ),
                                child: Text(s['status']!, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: statusColor)),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            IconButton(icon: const Icon(Icons.mail_outline_rounded, color: AppColors.primary), onPressed: () {}),
                            IconButton(icon: const Icon(Icons.phone_outlined, color: AppColors.primary), onPressed: () {}),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}