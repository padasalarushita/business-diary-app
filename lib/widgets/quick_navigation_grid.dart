import 'package:flutter/material.dart';

class QuickNavigationGrid extends StatelessWidget {
  const QuickNavigationGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Quick Navigation",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4, // એક લાઈનમાં ૪ આઈકોન
            mainAxisSpacing: 20,
            crossAxisSpacing: 10,
            children: [
              _buildNavItem(Icons.menu_book, "Ledger", Colors.blue),
              _buildNavItem(Icons.people_alt, "Customers", Colors.green),
              _buildNavItem(Icons.notifications, "Reminders", Colors.purple),
              _buildNavItem(Icons.bar_chart, "Reports", Colors.indigo),
              _buildNavItem(Icons.store, "My Vendors", Colors.pink),
              _buildNavItem(Icons.qr_code_scanner, "QR Code", Colors.orange),
              _buildNavItem(Icons.settings, "Settings", Colors.grey),
              _buildNavItem(Icons.headset_mic, "Support", Colors.teal),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center),
      ],
    );
  }
}