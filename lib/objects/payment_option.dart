
import 'package:flutter/material.dart';

class PaymentOption {
  final Color backgroundColor;
  final Color borderColor;
  final String iconPath;
  final String title;
  final String subtitle;
  final String description;
  final Color subtitleColor;

  PaymentOption({
    required this.backgroundColor,
    required this.borderColor,
    required this.iconPath,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.subtitleColor,
  });
}