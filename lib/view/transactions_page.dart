import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/transaction_provider.dart';
import 'package:money_managment_app/widgets/transaction_tile_widget.dart';
import 'package:provider/provider.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final transactions = provider.transactions;
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions'), centerTitle: true),
      body: transactions.isEmpty
          ? const Center(child: Text('No transactions found'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return TransactionTileWidget(transaction: transaction);
              },
            ),
    );
  }
}
