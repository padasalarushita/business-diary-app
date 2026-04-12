import 'package:flutter/material.dart';

class SummaryModel {
  final String title;
  final String amount;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  SummaryModel({
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}