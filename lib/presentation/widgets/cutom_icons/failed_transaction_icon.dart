import 'package:flutter/material.dart';
import 'package:hellome_test/core/theme/color_manager.dart';

class FailedTransactionIcon extends StatelessWidget {
  const FailedTransactionIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main circular background with blue arrows
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFE8F0FE), // light blue background
          ),
          child: Icon(
            Icons.repeat_rounded, // two-way arrows icon
            size: 16,
            color: ColorManager.primary, // primary color for the icon
          ),
        ),

        // Small circular red badge with upward arrow
        Positioned(
          bottom: -2,
          right: -2,
          child: Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white, // white border behind badge
            ),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFFFEBEE), // light red background
              ),
              child: Icon(
                Icons.arrow_upward,
                size: 10,
                color: ColorManager.error,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
