import 'package:cloud_firestore/cloud_firestore.dart' show CollectionReference, FirebaseFirestore;
import 'package:expence_tracker/models/transaction_model.dart';

class FirestoreServices {
  final CollectionReference _txRef =
      FirebaseFirestore.instance.collection('transactions');

  // Stream to fetch all transactions
  Stream<List<TransactionModel>> getTransactions() {
    return _txRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return TransactionModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  // Delete a transaction by ID
  Future<void> deleteTransaction(String id) async {
    await _txRef.doc(id).delete();
  }

  // Update an existing transaction
  Future<void> updateTransaction(TransactionModel tx) async {
    await _txRef.doc(tx.id).update(tx.toMap());
  }

  // Add a new transaction
  Future<void> addTransaction(TransactionModel tx) async {
    await _txRef.doc(tx.id).set(tx.toMap());
  }
}