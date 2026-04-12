import 'package:flutter/material.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transaction History")),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.history)),
            title: Text("Transaction #$index"),
            subtitle: const Text("Dec 28, 2023"),
            trailing: const Text("₹500", style: TextStyle(fontWeight: FontWeight.bold)),
          );
        },
      ),
    );
  }
}