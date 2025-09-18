import 'package:cloud_firestore/cloud_firestore.dart' show CollectionReference, FirebaseFirestore;
import 'package:expence_tracker/models/transaction_model.dart';

class FirestoreServices {
  final CollectionReference _txRef =
      FirebaseFirestore.instance.collection('transactions');

  Stream<List<TransactionModel>> getTransactions() {
    return _txRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return TransactionModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }
}