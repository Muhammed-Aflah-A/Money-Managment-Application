import 'package:flutter/material.dart';
import 'package:money_managment_app/model/transaction_model.dart';
import 'package:money_managment_app/notifier/transaction_provider.dart';
import 'package:money_managment_app/widgets/app_bar_widget.dart';
import 'package:provider/provider.dart';

class TransactionDetailsPage extends StatelessWidget {
  const TransactionDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final transaction = context
        .watch<TransactionProvider>()
        .selectedTransaction;
    if (transaction == null) {
      return const Scaffold(body: Center(child: Text('Transaction not found')));
    }
    final isIncome = transaction.type == TransactionType.income;
    return Scaffold(
      appBar: const AppBarWidget(title: 'Transaction Details'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                size: 60,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                '${isIncome ? '+' : '-'}₹'
                '${transaction.amount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: isIncome ? Colors.green : Colors.red,
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text('Title', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(transaction.title, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            const Text(
              'Category',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(transaction.category, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            const Text('Type', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(
              isIncome ? 'Income' : 'Expense',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            const Text('Date', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(
              '${transaction.date.day}/'
              '${transaction.date.month}/'
              '${transaction.date.year}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
