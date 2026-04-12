import 'package:flutter/material.dart';

class VendorModel {
  final String name;
  final String lastTransaction;
  final String amountOwed;
  final String logoPath;
  final String category;
  final bool isPaymentPending;

  VendorModel({
    required this.name,
    required this.lastTransaction,
    required this.amountOwed,
    required this.logoPath,
    required this.category,
    this.isPaymentPending = true,
  });
}