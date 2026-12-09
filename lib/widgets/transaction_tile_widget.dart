import 'package:flutter/material.dart';
import 'package:money_managment_app/model/transaction_model.dart';
import 'package:money_managment_app/notifier/transaction_provider.dart';
import 'package:provider/provider.dart';

class TransactionTileWidget extends StatelessWidget {
  final TransactionModel transaction;
  const TransactionTileWidget({super.key, required this.transaction});
  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == TransactionType.income;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        child: Icon(isIncome ? Icons.arrow_downward : Icons.arrow_upward),
      ),
      title: Text(transaction.title),
      subtitle: Text(
        '${transaction.category} • '
        '${transaction.date.day}/'
        '${transaction.date.month}/'
        '${transaction.date.year}',
      ),
      trailing: Text(
        '${isIncome ? '+' : '-'}₹'
        '${transaction.amount.toStringAsFixed(2)}',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isIncome ? Colors.green : Colors.red,
        ),
      ),
      onTap: () {
        context.read<TransactionProvider>().setSelectedTransaction(transaction);
        Navigator.pushNamed(context, '/transaction-details');
      },
    );
  }
}
