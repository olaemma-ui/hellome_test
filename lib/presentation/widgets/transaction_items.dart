import 'package:flutter/material.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';

class TransactionItem extends StatelessWidget {
  final IconData? icon;
  final Widget? iconWidget;
  final Color iconBgColor;
  final String title;
  final String date;
  final String time;
  final String amount;
  final String status;

  const TransactionItem({
    super.key,
    this.icon,
    this.iconWidget,
    required this.iconBgColor,
    required this.title,
    required this.date,
    required this.time,
    required this.amount,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    bool isSuccess = status.toLowerCase() == "success";

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Icon Circle
              iconWidget ?? Icon(icon, color: iconBgColor, size: 18),
              const SizedBox(width: 10),

              // Title + date/time
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: FontManager.getTextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: ColorManager.gray,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "$date • $time",
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),

          // Amount + status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: FontManager.getTextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ColorManager.gray,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isSuccess ? Colors.green[100] : Colors.red[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: isSuccess ? Colors.green : Colors.red,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
