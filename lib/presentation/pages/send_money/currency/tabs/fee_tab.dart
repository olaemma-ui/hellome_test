import 'package:flutter/widgets.dart';

class FeeTab extends StatelessWidget {
  final String fee;
  final String discount;
  final String payableAmount;
  const FeeTab({
    super.key,
    required this.fee,
    required this.discount,
    required this.payableAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow(
          label: "Fee :",
          value: "£ $fee",
          labelColor: const Color(0xFF4A5A71), // dark bluish gray
          valueColor: const Color(0xFF123B60), // deep blue
        ),
        const SizedBox(height: 12),
        _buildRow(
          label: "Discount :",
          value: "£ $discount",
          labelColor: const Color(0xFF4A5A71), // grayish
          valueColor: const Color(0xFF123B60), // deep blue
        ),
        const SizedBox(height: 16),
        _buildRow(
          label: "Payable Amount :",
          value: "£ $payableAmount",
          labelColor: const Color(0xFF00A859), // green
          valueColor: const Color(0xFF00A859), // green
          isBold: true,
        ),
      ],
    );
  }

  Widget _buildRow({
    required String label,
    required String value,
    required Color labelColor,
    required Color valueColor,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            color: labelColor,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
