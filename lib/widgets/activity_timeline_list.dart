import 'package:flutter/material.dart';

class ActivityTimelineSection extends StatelessWidget {
  const ActivityTimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Activity Timeline", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("Filter", style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 16),

          // લિસ્ટ આઈટમ્સ
          _buildActivityItem(
            title: "Paid to Mangroliya Tea Shop",
            subtitle: "PAID • Tea Purchase • 2:30 PM",
            amount: "-₹20",
            amountColor: Colors.red,
            icon: Icons.arrow_upward,
            iconColor: Colors.red,
            bgColor: Colors.red.shade50,
          ),
          _buildActivityItem(
            title: "Received from Anita",
            subtitle: "RECEIVED • UPI • 11:45 AM",
            amount: "+₹100",
            amountColor: Colors.green,
            icon: Icons.arrow_downward,
            iconColor: Colors.green,
            bgColor: Colors.green.shade50,
          ),
          _buildActivityItem(
            title: "Udhar to Ramesh",
            subtitle: "CREDIT • Pending Payment • 9:20 AM",
            amount: "₹50",
            amountColor: Colors.orange,
            icon: Icons.credit_card,
            iconColor: Colors.orange,
            bgColor: Colors.orange.shade50,
          ),

          // Load More Button
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Load More Activities", style: TextStyle(color: Colors.black54)),
            ),
          ),
        ],
      ),
    );
  }

  // એક સિંગલ એક્ટિવિટી આઈટમ બનાવવા માટેનું હેલ્પર ફંક્શન
  Widget _buildActivityItem({
    required String title,
    required String subtitle,
    required String amount,
    required Color amountColor,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
          Text(amount, style: TextStyle(color: amountColor, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}