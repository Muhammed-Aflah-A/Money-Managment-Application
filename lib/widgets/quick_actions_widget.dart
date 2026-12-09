import 'package:flutter/material.dart';

class QuickActionsWidget extends StatelessWidget {
  final VoidCallback onAddIncome;
  final VoidCallback onAddExpense;

  const QuickActionsWidget({
    super.key,
    required this.onAddIncome,
    required this.onAddExpense,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onAddIncome,
            icon: const Icon(Icons.arrow_downward, color: Colors.green),
            label: const Text(
              'Add Income',
              style: TextStyle(color: Colors.green),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onAddExpense,
            icon: const Icon(Icons.arrow_upward, color: Colors.red),
            label: const Text(
              'Add Expense',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }
}
