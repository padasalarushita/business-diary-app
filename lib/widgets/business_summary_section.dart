import 'package:flutter/material.dart';
import '../models/summary_model.dart';

class BusinessSummarySection extends StatelessWidget {
  // હવે આપણે ફક્ત લિસ્ટ અને પેન્ડિંગ કાઉન્ટ જ લઈશું
  final List<SummaryModel> summaries;
  final int pendingCount;

  const BusinessSummarySection({
    super.key,
    required this.summaries,
    required this.pendingCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ૧. ટાઇટલ અને View All
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "My Business Summary",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text("View All", style: TextStyle(color: Colors.blue)),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ૨. ડાયનેમિક કાર્ડ્સ (summaries લિસ્ટ માંથી)
          // અહીં આપણે Row ની અંદર map નો ઉપયોગ કરીને બધા જ કાર્ડ્સ બતાવીશું
          Row(
            children: summaries.map((item) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    // છેલ્લા કાર્ડ સિવાય બધામાં જમણી બાજુ જગ્યા આપવી
                    right: summaries.indexOf(item) != summaries.length - 1 ? 16 : 0,
                  ),
                  child: _SummaryCard(
                    title: item.title,
                    amount: "₹${item.amount}",
                    subtitle: item.subtitle,
                    icon: item.icon,
                    iconColor: item.iconColor,
                    bgColor: item.bgColor,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          // ૩. Pending Customers કાર્ડ (મોટું કાર્ડ)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade100),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.people, color: Colors.orange),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Pending Customers", style: TextStyle(color: Colors.grey, fontSize: 13)),
                      Text(
                        "$pendingCount",
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("View List", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// સિંગલ નાના કાર્ડ માટે પ્રાઇવેટ વિજેટ (આ સેમ રહેશે)
class _SummaryCard extends StatelessWidget {
  final String title, amount, subtitle;
  final IconData icon;
  final Color iconColor, bgColor;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              Text(subtitle, style: TextStyle(color: iconColor, fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
          Text(amount, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}