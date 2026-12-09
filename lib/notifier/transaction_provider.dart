import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:money_managment_app/model/transaction_model.dart';
import 'package:money_managment_app/db/transaction_firestore_db.dart';

class TransactionProvider extends ChangeNotifier {
  final TransactionFirestoreDb _db = TransactionFirestoreDb();
  final List<TransactionModel> _transactions = [];
  List<TransactionModel> get transactions => _transactions;
  final formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  String? savedTitle;
  double? savedAmount;
  String? selectedCategory;
  DateTime selectedDate = DateTime.now();
  final List<String> categories = [
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Entertainment',
    'Health',
    'Salary',
    'Business',
    'Other',
  ];
  TransactionModel? _selectedTransaction;
  TransactionModel? get selectedTransaction => _selectedTransaction;
  void setSelectedTransaction(TransactionModel transaction) {
    _selectedTransaction = transaction;
    notifyListeners();
  }

  String? validateTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a title';
    }
    if (value.trim().length < 2) {
      return 'Title must be at least 2 characters';
    }
    return null;
  }

  String? validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter an amount';
    }
    final amount = double.tryParse(value.trim());
    if (amount == null) {
      return 'Enter a valid amount';
    }
    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }
    return null;
  }

  String? validateCategory(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select a category';
    }
    return null;
  }

  void saveTitle(String? value) {
    savedTitle = value?.trim();
  }

  void saveAmount(String? value) {
    savedAmount = double.tryParse(value?.trim() ?? '');
  }

  void setCategory(String? category) {
    selectedCategory = category;
    notifyListeners();
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (pickedDate == null) {
      return;
    }
    selectedDate = pickedDate;
    notifyListeners();
  }

  bool validateAndSaveForm() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    formKey.currentState!.save();
    if (selectedCategory == null) {
      return false;
    }
    if (savedTitle == null || savedTitle!.isEmpty) {
      return false;
    }
    if (savedAmount == null) {
      return false;
    }
    return true;
  }

  TransactionModel createTransaction(TransactionType type) {
    return TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: savedTitle!,
      category: selectedCategory!,
      amount: savedAmount!,
      type: type,
      date: selectedDate,
    );
  }

  Future<bool> addTransaction(TransactionModel transaction) async {
    try {
      await _db.addTransaction(transaction);
      _transactions.add(transaction);
      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      log('FAILED TO ADD TRANSACTION');
      log('Error: $e');
      log('StackTrace: $stackTrace');
      return false;
    }
  }

  Future<void> loadTransactions() async {
    try {
      final transactions = await _db.getTransactions();
      _transactions
        ..clear()
        ..addAll(transactions);
      notifyListeners();
    } catch (e) {
      log('Failed to load transactions: $e');
    }
  }

  Future<bool> updateTransaction(TransactionModel updatedTransaction) async {
    try {
      await _db.updateTransaction(updatedTransaction);
      final index = _transactions.indexWhere(
        (transaction) => transaction.id == updatedTransaction.id,
      );
      if (index == -1) {
        return false;
      }
      _transactions[index] = updatedTransaction;
      notifyListeners();
      return true;
    } catch (e) {
      log('Failed to update transaction: $e');
      return false;
    }
  }

  Future<bool> deleteTransaction(String id) async {
    try {
      await _db.deleteTransaction(id);
      _transactions.removeWhere((transaction) => transaction.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      log('Failed to delete transaction: $e');
      return false;
    }
  }

  double get totalIncome {
    return _transactions
        .where((transaction) => transaction.type == TransactionType.income)
        .fold(0, (sum, transaction) => sum + transaction.amount);
  }

  double get totalExpense {
    return _transactions
        .where((transaction) => transaction.type == TransactionType.expense)
        .fold(0, (sum, transaction) => sum + transaction.amount);
  }

  double get balance {
    return totalIncome - totalExpense;
  }

  void clearForm() {
    titleController.clear();
    amountController.clear();
    savedTitle = null;
    savedAmount = null;
    selectedCategory = null;
    selectedDate = DateTime.now();
    formKey.currentState?.reset();
    notifyListeners();
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }
}
