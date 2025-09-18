import 'package:expence_tracker/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

// Firestore Service
class FirestoreService {
  final CollectionReference _txRef = FirebaseFirestore.instance.collection(
    'transactions',
  );

  Future<void> addTransaction(TransactionModel tx) async {
    await _txRef.doc(tx.id).set(tx.toMap());
  }
}

// Add Transaction Screen
class AddTransactionScreen extends StatefulWidget {
  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  String selectedCategory = 'Food';
  bool isIncome = false;
  DateTime selectedDate = DateTime.now();

  final List<String> categories = [
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Entertainment',
    'Health',
    'Salary',
    'Freelance',
    'Investment',
    'Other',
  ];

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _saveTransaction() async {
    final tx = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text,
      amount: double.parse(amountController.text),
      category: selectedCategory,
      date: selectedDate,
      isIncome: isIncome,
    );

    await FirestoreService().addTransaction(tx);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.lightGreen,
      title: Text('Add Transaction',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Amount',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text('Type:'),
                SizedBox(width: 10),
                ChoiceChip(
                  label: Text('Income'),
                  selected: isIncome,
                  onSelected: (val) => setState(() => isIncome = true),
                ),
                SizedBox(width: 10),
                ChoiceChip(
                  label: Text('Expense'),
                  selected: !isIncome,
                  onSelected: (val) => setState(() => isIncome = false),
                ),SizedBox(width: 10,),DropdownButton<String>(
              value: selectedCategory,
              onChanged: (val) => setState(() => selectedCategory = val!),
              items: categories
                  .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                  .toList(),
            ),
              ],
            ),
            
           
            SizedBox(height: 10),
            Row(
              children: [
                Text('Date: ${DateFormat.yMMMd().format(selectedDate)}'),
                TextButton(onPressed: _pickDate, child: Text('Pick Date')),
              ],
            ),
            Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
              onPressed: _saveTransaction,
              child: Text('Save Transaction'),
            ),
          ],
        ),
      ),
    );
  }
}
