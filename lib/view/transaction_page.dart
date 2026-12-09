import 'package:flutter/material.dart';
import 'package:money_managment_app/model/transaction_model.dart';
import 'package:money_managment_app/notifier/transaction_provider.dart';
import 'package:money_managment_app/widgets/transaction_category_dropdown_widget.dart';
import 'package:money_managment_app/widgets/transaction_date_widget.dart';
import 'package:money_managment_app/widgets/transaction_text_field_widget.dart';
import 'package:provider/provider.dart';

class TransactionPage extends StatelessWidget {
  final TransactionType transactionType;

  const TransactionPage({super.key, required this.transactionType});

  @override
  Widget build(BuildContext context) {
    return Consumer<TransactionProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              transactionType == TransactionType.income
                  ? 'Add Income'
                  : 'Add Expense',
            ),
            centerTitle: true,
          ),
          body: Form(
            key: provider.formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TransactionTextFieldWidget(
                  labelText: 'Title',
                  hintText: 'Enter title',
                  controller: provider.titleController,
                  validator: provider.validateTitle,
                  onSaved: provider.saveTitle,
                ),
                const SizedBox(height: 16),
                TransactionTextFieldWidget(
                  labelText: 'Amount',
                  hintText: 'Enter amount',
                  controller: provider.amountController,
                  validator: provider.validateAmount,
                  onSaved: provider.saveAmount,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
                const SizedBox(height: 16),
                TransactionCategoryDropdownWidget(
                  categories: provider.categories,
                  selectedCategory: provider.selectedCategory,
                  validator: provider.validateCategory,
                  onChanged: provider.setCategory,
                ),
                const SizedBox(height: 8),
                TransactionDateWidget(
                  selectedDate: provider.selectedDate,
                  onTap: () {
                    provider.selectDate(context);
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () async {
                      final isValid = provider.validateAndSaveForm();
                      if (!isValid) {
                        return;
                      }
                      final transaction = provider.createTransaction(
                        transactionType,
                      );
                      final success = await provider.addTransaction(
                        transaction,
                      );
                      if (!context.mounted) {
                        return;
                      }
                      if (!success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Failed to save transaction'),
                          ),
                        );
                        return;
                      }
                      provider.clearForm();
                      Navigator.pop(context);
                    },
                    child: Text(
                      transactionType == TransactionType.income
                          ? 'Add Income'
                          : 'Add Expense',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
