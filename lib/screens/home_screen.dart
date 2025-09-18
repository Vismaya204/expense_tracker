import 'package:flutter/material.dart';
import 'package:expence_tracker/models/transaction_model.dart';
import 'package:expence_tracker/services/firestore_service.dart';
import 'package:expence_tracker/screens/add_transaction_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final FirestoreServices _firestoreService = FirestoreServices();

  Widget _buildSummaryItem(String label, double amount, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(
          '₹${amount.toStringAsFixed(2)}',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.lightGreen,
      title: const Text('Expense Tracker',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>  AddTransactionScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<TransactionModel>>(
        stream: _firestoreService.getTransactions(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No transactions yet.'));
          }

          final transactions = snapshot.data!;
          final totalIncome = transactions
              .where((tx) => tx.isIncome)
              .fold(0.0, (sum, tx) => sum + tx.amount);
          final totalExpense = transactions
              .where((tx) => !tx.isIncome)
              .fold(0.0, (sum, tx) => sum + tx.amount);
          final totalBalance = totalIncome - totalExpense;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildSummaryItem('Balance', totalBalance, Colors.blue),
                        _buildSummaryItem('Income', totalIncome, Colors.green),
                        _buildSummaryItem('Expense', totalExpense, Colors.red),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final tx = transactions[index];
                    return ListTile(
                      title: Text(tx.title),
                      subtitle: Text('${tx.category} • ${tx.date.toLocal()}'),
                      trailing: Text(
                        (tx.isIncome ? '+' : '-') + '₹${tx.amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: tx.isIncome ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}