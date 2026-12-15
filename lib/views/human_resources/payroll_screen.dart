import 'package:flutter/material.dart';
import 'package:erp_mobile/utils/app_colors.dart';

class PayrollScreen extends StatelessWidget {
  const PayrollScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payroll & Payslips')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Current Month (October 2026)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.dark)),
          const SizedBox(height: 12),
          Card(
            color: AppColors.primary,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Net Salary', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text('\$4,250.00', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _PayBreakdown(label: 'Basic Pay', amount: '\$3,500.00'),
                      _PayBreakdown(label: 'Allowances (+)', amount: '\$1,000.00'),
                      _PayBreakdown(label: 'Taxes (-)', amount: '\$250.00'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Payslip History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.dark)),
          const SizedBox(height: 12),
          ...['September 2026', 'August 2026', 'July 2026'].map((month) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              leading: const CircleAvatar(backgroundColor: AppColors.pale, child: Icon(Icons.description_outlined, color: AppColors.primary)),
              title: Text(month, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Net: \$4,250.00'),
              trailing: OutlinedButton(
                onPressed: () {},
                child: const Text('Download PDF'),
              ),
            ),
          )),
        ],
      ),
    );
  }
}

class _PayBreakdown extends StatelessWidget {
  final String label;
  final String amount;
  const _PayBreakdown({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 4),
        Text(amount, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }
}