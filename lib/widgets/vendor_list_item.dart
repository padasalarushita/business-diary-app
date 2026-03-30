import 'package:flutter/material.dart';

import '../models/vendor_model.dart';
// તમારા મોડેલને ઇમ્પોર્ટ કરો
// import 'package:your_app/models/vendor_model.dart';

class VendorListItem extends StatelessWidget {
  final VendorModel vendor; // આખું મોડેલ પાસ કરવું બેસ્ટ પ્રેક્ટિસ છે

  const VendorListItem({super.key, required this.vendor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // ૧. logoPath નો ઉપયોગ
              Container(
                height: 45, width: 45,
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.asset(vendor.logoPath),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ૨. name નો ઉપયોગ
                    Text(vendor.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    // ૩. lastTransaction નો ઉપયોગ
                    Text("Last: ${vendor.lastTransaction}",
                        style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const Spacer(),
          const Text("You Owe", style: TextStyle(color: Colors.grey, fontSize: 12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ૪. amountOwed નો ઉપયોગ
              Text("₹${vendor.amountOwed}",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),

              // ૫. isPaymentPending (Status) મુજબ બટન
              if (vendor.isPaymentPending)
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Pay Now", style: TextStyle(color: Colors.white)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}