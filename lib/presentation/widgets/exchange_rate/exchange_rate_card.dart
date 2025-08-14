// widgets/exchange_rate_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/objects/exchange_rate.dart';

class ExchangeRateCard extends StatelessWidget {
  final ExchangeRate exchangeRate;

  const ExchangeRateCard({super.key, required this.exchangeRate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(exchangeRate.fromFlag, width: 24, height: 24),
          const SizedBox(width: 6),
          Text(
            exchangeRate.fromCurrency,
            style: FontManager.getTextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 6),
          Icon(
            Icons.arrow_right_alt_rounded,
            size: 20,
            color: ColorManager.gray,
          ),
          const SizedBox(width: 6),
          SvgPicture.asset(exchangeRate.toFlag, width: 24, height: 24),
          const SizedBox(width: 6),
          Text(
            exchangeRate.toCurrency,
            style: FontManager.getTextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            exchangeRate.rate,
            style: FontManager.getTextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
