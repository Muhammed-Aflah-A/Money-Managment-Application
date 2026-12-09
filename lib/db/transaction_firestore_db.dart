import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:money_managment_app/model/transaction_model.dart';

class TransactionFirestoreDb {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  CollectionReference<Map<String, dynamic>> get _transactionCollection {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User not signed in');
    }
    return _db.collection('users').doc(user.uid).collection('transactions');
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    await _transactionCollection.doc(transaction.id).set(transaction.toMap());
  }

  Future<List<TransactionModel>> getTransactions() async {
    final snapshot = await _transactionCollection.get();
    return snapshot.docs.map((doc) {
      return TransactionModel.fromMap(doc.data());
    }).toList();
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    await _transactionCollection
        .doc(transaction.id)
        .update(transaction.toMap());
  }

  Future<void> deleteTransaction(String transactionId) async {
    await _transactionCollection.doc(transactionId).delete();
  }
}
