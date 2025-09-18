import 'package:expence_tracker/firebase_options.dart';
import 'package:expence_tracker/screens/add_transaction_screen.dart';
import 'package:expence_tracker/screens/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home:Home(),debugShowCheckedModeBanner: false);
  }
}
