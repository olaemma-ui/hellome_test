import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';

class ListTileWidget extends StatelessWidget {
  final Color color;
  final String initials;
  final String name;
  final String bank;
  final String account;
  final String flag;

  const ListTileWidget({
    super.key,
    required this.color,
    required this.initials,
    required this.name,
    required this.bank,
    required this.account,
    required this.flag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Circle Avatar with initials
          CircleAvatar(
            radius: 22,
            backgroundColor: ColorManager.gray400,
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Name and Account
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: FontManager.getTextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: ColorManager.secondaryBase, // dark blue
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "$account – $bank",
                  style: FontManager.getTextStyle(
                    color: ColorManager.primary, // grayish blue
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          // Flag
          SvgPicture.asset(flag, width: 24, height: 24),
        ],
      ),
    );
  }
}
