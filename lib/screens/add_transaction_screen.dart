import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expence_tracker/models/transaction_model.dart';
import 'package:expence_tracker/services/firestore_service.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionModel? transaction;

  const AddTransactionScreen({Key? key, this.transaction}) : super(key: key);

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

  @override
  void initState() {
    super.initState();
    if (widget.transaction != null) {
      titleController.text = widget.transaction!.title;
      amountController.text = widget.transaction!.amount.toString();
      selectedCategory = widget.transaction!.category;
      selectedDate = widget.transaction!.date;
      isIncome = widget.transaction!.isIncome;
    }
  }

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
      id: widget.transaction?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text,
      amount: double.tryParse(amountController.text) ?? 0.0,
      category: selectedCategory,
      date: selectedDate,
      isIncome: isIncome,
    );

    final service = FirestoreServices();
    if (widget.transaction == null) {
      await service.addTransaction(tx);
    } else {
      await service.updateTransaction(tx);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightGreen,
        title: Text(
          widget.transaction == null ? 'Add Transaction' : 'Edit Transaction',
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [SizedBox(height: 40,),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: 'Title',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Amount',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text('Type:'),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text('Income'),
                  selected: isIncome,
                  onSelected: (val) => setState(() => isIncome = true),
                ),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text('Expense'),
                  selected: !isIncome,
                  onSelected: (val) => setState(() => isIncome = false),
                ),
                const SizedBox(width: 10),
                DropdownButton<String>(
                  value: selectedCategory,
                  onChanged: (val) => setState(() => selectedCategory = val!),
                  items: categories
                      .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text('Date: ${DateFormat.yMMMd().format(selectedDate)}'),
                TextButton(onPressed: _pickDate, child: const Text('Pick Date')),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: _saveTransaction,
              child: Text(widget.transaction == null ? 'Save Transaction' : 'Update Transaction'),
            ),
          ],
        ),
      ),
    );
  }
}