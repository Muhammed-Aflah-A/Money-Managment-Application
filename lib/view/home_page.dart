import 'package:flutter/material.dart';
import 'package:money_managment_app/notifier/transaction_provider.dart';
import 'package:money_managment_app/widgets/app_bar_widget.dart';
import 'package:money_managment_app/widgets/balance_card_widget.dart';
import 'package:money_managment_app/widgets/drawer_widget.dart';
import 'package:money_managment_app/widgets/expense_widget.dart';
import 'package:money_managment_app/widgets/income_widget.dart';
import 'package:money_managment_app/widgets/quick_actions_widget.dart';
import 'package:money_managment_app/widgets/recent_transactions_widget.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().loadTransactions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final transactionProvider = context.watch<TransactionProvider>();
    return Scaffold(
      appBar: AppBarWidget(title: "Money Managment"),
      drawer: DrawerWidget(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            BalanceCardWidget(balance: transactionProvider.balance),
            const SizedBox(height: 20),
            IncomeWidget(amount: transactionProvider.totalIncome),
            const SizedBox(height: 10),
            ExpenseWidget(amount: transactionProvider.totalExpense),
            const SizedBox(height: 20),
            QuickActionsWidget(
              onAddIncome: () {
                Navigator.pushNamed(context, '/add-income');
              },
              onAddExpense: () {
                Navigator.pushNamed(context, '/add-expense');
              },
            ),
            const SizedBox(height: 30),
            const RecentTransactionsWidget(),
          ],
        ),
      ),
    );
  }
}
