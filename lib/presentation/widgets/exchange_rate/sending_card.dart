// widgets/sending_card.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/objects/exchange_rate.dart';

class SendingCard extends StatelessWidget {
  final SendingInfo sendingInfo;

  const SendingCard({super.key, required this.sendingInfo});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.primary50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 4,
                  children: [
                    Icon(Icons.north_east, size: 16, color: Colors.grey),
                    Text(
                      "You're sending",
                      style: FontManager.getTextStyle(
                        fontWeight: FontWeight.w500,
                        color: ColorManager.textDefault,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                // height: 40,
                decoration: BoxDecoration(
                  color: ColorManager.white,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(12),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      'Promo Credit',
                      style: FontManager.getTextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      '£10.00',
                      style: FontManager.getTextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: ColorManager.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Available Balance:",
                      textAlign: TextAlign.right,
                      style: FontManager.getTextStyle(
                        fontWeight: FontWeight.w500,
                        color: ColorManager.textDefault,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      sendingInfo.balance,
                      textAlign: TextAlign.right,
                      style: FontManager.getTextStyle(
                        fontWeight: FontWeight.bold,
                        color: ColorManager.gray,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 16,
              children: [
                Flexible(
                  child: TextField(
                    controller: sendingInfo.amountController,
                    cursorColor: ColorManager.textDefault,
                    cursorHeight: 20,
                    keyboardType: TextInputType.number,
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      hintText: "Enter amount",
                      hintStyle: TextStyle(color: Colors.grey),
                      fillColor: Colors.transparent,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                    ),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        sendingInfo.currencyFlag,
                        width: 16,
                        height: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        sendingInfo.currencyCode,
                        style: FontManager.getTextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: ColorManager.secondary,
                        ),
                      ),
                      const Icon(
                        CupertinoIcons.chevron_down,
                        size: 16,
                        color: ColorManager.secondary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
