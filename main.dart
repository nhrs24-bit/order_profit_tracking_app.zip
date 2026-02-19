
import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(BusinessProApp());
}

class BusinessProApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Business Pro Manager',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: DashboardScreen(),
    );
  }
}
