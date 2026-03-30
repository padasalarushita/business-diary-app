import 'package:flutter/material.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.count(
        shrinkWrap: true, // કન્ટેન્ટ મુજબ હાઈટ લેશે
        physics: const NeverScrollableScrollPhysics(), // પેજ સાથે જ સ્ક્રોલ થશે
        crossAxisCount: 2, // એક લાઈનમાં ૨ બટન
        crossAxisSpacing: 12, // આડી જગ્યા
        mainAxisSpacing: 12, // ઊભી જગ્યા
        childAspectRatio: 2.1, // બટનનો આકાર સેટ કરવા
        children: [
          _ActionCard(
            title: "Add Entry",
            icon: Icons.add,
            iconColor: Colors.blue,
            bgColor: Colors.blue.shade50,
            onTap: () {},
          ),
          _ActionCard(
            title: "Add Customer",
            icon: Icons.person_add_alt_1,
            iconColor: Colors.green,
            bgColor: Colors.green.shade50,
            onTap: () {},
          ),
          _ActionCard(
            title: "Send Reminder",
            icon: Icons.notifications_active_outlined,
            iconColor: Colors.purple,
            bgColor: Colors.purple.shade50,
            onTap: () {},
          ),
          _ActionCard(
            title: "View Reports",
            icon: Icons.analytics_outlined,
            iconColor: Colors.indigo,
            bgColor: Colors.indigo.shade50,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}