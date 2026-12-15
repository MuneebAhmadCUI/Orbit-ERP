import 'package:flutter/material.dart';
import 'package:erp_mobile/utils/app_colors.dart';

class RecruitmentScreen extends StatelessWidget {
  const RecruitmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final jobs = [
      {'title': 'Visiting Lecturer - AI & ML', 'dept': 'Computer Science', 'applicants': 45, 'status': 'Open'},
      {'title': 'Admissions Counselor', 'dept': 'Administration', 'applicants': 120, 'status': 'Interviewing'},
      {'title': 'Lab Assistant', 'dept': 'Physics', 'applicants': 12, 'status': 'Hired'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Recruitment')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('New Job'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: jobs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final job = jobs[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(job['title'].toString(), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                      Chip(
                        label: Text(job['status'].toString()),
                        backgroundColor: AppColors.pale,
                        labelStyle: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(job['dept'].toString(), style: const TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.people_alt_outlined, color: AppColors.muted, size: 20),
                      const SizedBox(width: 8),
                      Text('${job['applicants']} Applicants', style: const TextStyle(fontWeight: FontWeight.w600)),
                      const Spacer(),
                      FilledButton.tonal(
                        onPressed: () {},
                        child: const Text('View Pipeline'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}