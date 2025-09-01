import 'package:expence_tracker/home.dart';
import 'package:flutter/material.dart';

class Addtransaction extends StatefulWidget {
  const Addtransaction({super.key});

  @override
  State<Addtransaction> createState() => _AddtransactionState();
}

class _AddtransactionState extends State<Addtransaction> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Add Transation",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Align(alignment: Alignment.topLeft, child: Text("Amount")),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Align(alignment: Alignment.topLeft, child: Text("Description")),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Enter Description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Align(alignment: Alignment.topLeft, child: Text("Type")),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: Text("Income"),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                ),
                SizedBox(width: 100),
                ElevatedButton(
                  onPressed: () {},
                  child: Text("Expense"),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Align(alignment: Alignment.topLeft,child: Text("Category")),
          SizedBox(height: 20),
          
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(mainAxisSize: MainAxisSize.min,
                children: [
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Food",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),SizedBox(width: 100,),
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Transport",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),
                ],
              ),
            ),
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(mainAxisSize: MainAxisSize.min,
                children: [
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Shopping",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),SizedBox(width: 100,),
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("bills",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),
                ],
              ),
            ),Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(mainAxisSize: MainAxisSize.min,
                children: [
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Entertainment",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),SizedBox(width: 100,),
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Health",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),
                ],
              ),
            ),Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(mainAxisSize: MainAxisSize.min,
                children: [
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Salary",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),SizedBox(width: 100,),
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Freelance",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),
                ],
              ),
            ),Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(mainAxisSize: MainAxisSize.min,
                children: [
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Investment",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),SizedBox(width: 100,),
                  Container(height: 50,width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),child: Center(child: Text("Other",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
                  ),
                ],
              ),
            ),SizedBox(height: 10,),
            Text("Date"),
            TextField(decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),),
           
            ElevatedButton(onPressed: () {
              
            }, child:Text("Sent details"),style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,foregroundColor: Colors.white,shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))),)
        ],
      ),
    );
  }
}
