import 'package:flutter/material.dart';
import 'package:erp_mobile/utils/app_colors.dart';
import 'package:erp_mobile/views/widgets/erp_form_fields.dart';

class LeaveManagementScreen extends StatelessWidget {
  const LeaveManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Leave Management')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showApplyLeaveBottomSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Apply Leave'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Leave Balances', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.dark)),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const _LeaveProgress(title: 'Casual Leave', used: 8, total: 12, color: Colors.blue),
                  const SizedBox(height: 16),
                  const _LeaveProgress(title: 'Medical Leave', used: 2, total: 10, color: Colors.red),
                  const SizedBox(height: 16),
                  const _LeaveProgress(title: 'Annual Leave', used: 5, total: 20, color: Colors.orange),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Recent Applications', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.dark)),
          const SizedBox(height: 12),
          const _LeaveHistoryCard(type: 'Medical Leave', date: 'Oct 10 - Oct 12, 2026', status: 'Approved', color: Colors.green),
          const SizedBox(height: 8),
          const _LeaveHistoryCard(type: 'Casual Leave', date: 'Nov 05, 2026', status: 'Pending', color: Colors.orange),
        ],
      ),
    );
  }

  void _showApplyLeaveBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 24, right: 24, top: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Apply for Leave', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Leave Type'),
              items: ['Casual', 'Medical', 'Annual'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) {},
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: ErpTextField(controller: TextEditingController(), label: 'Start Date', hint: 'YYYY-MM-DD')),
                const SizedBox(width: 12),
                Expanded(child: ErpTextField(controller: TextEditingController(), label: 'End Date', hint: 'YYYY-MM-DD')),
              ],
            ),
            ErpTextField(controller: TextEditingController(), label: 'Reason', maxLines: 3),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Submit Application')),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _LeaveProgress extends StatelessWidget {
  final String title;
  final int used;
  final int total;
  final Color color;

  const _LeaveProgress({required this.title, required this.used, required this.total, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text('$used / $total Days', style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.muted)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: used / total,
            minHeight: 12,
            backgroundColor: color.withAlpha(51),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}

class _LeaveHistoryCard extends StatelessWidget {
  final String type;
  final String date;
  final String status;
  final Color color;

  const _LeaveHistoryCard({required this.type, required this.date, required this.status, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: CircleAvatar(backgroundColor: color.withAlpha(25), child: Icon(Icons.date_range, color: color)),
        title: Text(type, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(date),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: color.withAlpha(25), borderRadius: BorderRadius.circular(12)),
          child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
        ),
      ),
    );
  }
}