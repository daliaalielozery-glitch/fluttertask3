import 'package:flutter/material.dart';
import 'package:thirdfluttertask/screens/homescreen.dart';

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}
