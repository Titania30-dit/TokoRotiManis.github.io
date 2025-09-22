import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[50],
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.brown[400],
      ),
      body: Center(
        child: Text(
          "Selamat datang di Dashboard 🍞",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.brown[700],
          ),
        ),
      ),
    );
  }
}
