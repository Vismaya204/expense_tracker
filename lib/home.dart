import 'package:flutter/material.dart';

class Expense extends StatefulWidget {
  const Expense({super.key});

  @override
  State<Expense> createState() => _ExpenseState();
}

class _ExpenseState extends State<Expense> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Align(alignment: Alignment.topLeft,
                child: Text(
                  "Expense Tracker",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(height: 150,width: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),border: Border.all(color: Colors.white),
                ),
              ),
            
              Container(
                color: Colors.white,
                height:double.infinity ,
                width: 500,
                child: Column(
                  children: [
                    Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: "Search transactions",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),StreamBuilder(stream: get_transaction, builder: (context, snapshot) {
                      if(!snapshot.hasData){return Center(child: CircularProgressIndicator(),);}
                      
                    },
                    final recentdata=snapshot.data!.docs;
                    return Expanded(child:))
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: CircleAvatar(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
