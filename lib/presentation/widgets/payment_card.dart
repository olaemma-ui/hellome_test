import 'package:flutter/material.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/objects/payment_option.dart';

class PaymentCard extends StatelessWidget {
  final PaymentOption option;
  const PaymentCard({super.key, required this.option});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: option.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: option.borderColor,
          width: option.borderColor == Colors.transparent ? 0 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.asset(
              option.iconPath,
              height: 60,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: RichText(
              text: TextSpan(
                style: FontManager.getTextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(text: option.title),
                  if (option.subtitle.isNotEmpty) ...[
                    const TextSpan(text: '  '),
                    TextSpan(
                      text: option.subtitle,
                      style: FontManager.getTextStyle(
                        fontSize: 8,
                        color: option.subtitleColor,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            option.description,
            style: FontManager.getTextStyle(
              fontSize: 12,
              color: Colors.grey,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
