import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/transaction_provider.dart';
import 'package:money_managment_app/widgets/transaction_tile_widget.dart';
import 'package:provider/provider.dart';

class RecentTransactionsWidget extends StatelessWidget {
  const RecentTransactionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final transactionProvider = context.watch<TransactionProvider>();
    final transactions = transactionProvider.transactions.reversed
        .take(5)
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Transactions',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        if (transactions.isEmpty)
          const Center(child: Text('No transactions yet'))
        else
          ...transactions.map(
            (transaction) => TransactionTileWidget(transaction: transaction),
          ),
      ],
    );
  }
}
