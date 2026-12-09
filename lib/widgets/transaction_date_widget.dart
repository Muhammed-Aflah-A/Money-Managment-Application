import 'package:flutter/material.dart';

class TransactionDateWidget extends StatelessWidget {
  final DateTime selectedDate;
  final VoidCallback onTap;

  const TransactionDateWidget({
    super.key,
    required this.selectedDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Date'),
      subtitle: Text(
        '${selectedDate.day}/'
        '${selectedDate.month}/'
        '${selectedDate.year}',
      ),
      trailing: const Icon(Icons.calendar_month),
      onTap: onTap,
    );
  }
}
