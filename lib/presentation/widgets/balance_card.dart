import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hellome_test/core/utils/screen_utils.dart';
import 'package:showcaseview/showcaseview.dart';

import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/core/utils/asset_manager.dart';

class BalanceCard extends StatelessWidget {
  final GlobalKey accountDetailsKey, addFundsKey, conversionKey, moreKey;

  const BalanceCard({
    super.key,
    required this.accountDetailsKey,
    required this.addFundsKey,
    required this.conversionKey,
    required this.moreKey,
  });

  @override
  Widget build(BuildContext context) {
    final showcaseItems = [
      {
        'key': accountDetailsKey,
        'title': 'Account Details',
        'desc':
            'View your account number and banking info for sending '
            'or receiving funds. Share details easily to get paid.',
        'icon': Icons.account_balance_outlined,
        'label': 'Account',
      },
      {
        'key': addFundsKey,
        'title': 'Add Funds',
        'desc':
            'Top up your account balance from a linked card or bank. '
            'Quick and seamless funding.',
        'icon': Icons.add_rounded,
        'label': 'Add fund',
      },
      {
        'key': conversionKey,
        'title': 'Conversion',
        'desc':
            'Exchange your funds into other currencies with ease. '
            'Real-time rates, no stress.',
        'icon': Icons.repeat_rounded,
        'label': 'Conversion',
      },
      {
        'key': moreKey,
        'title': 'More',
        'desc':
            'Explore additional features and settings. '
            'Everything else you might need, in one place.',
        'icon': Icons.more_horiz,
        'label': '',
      },
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            ColorManager.primary,
            ColorManager.primary.withOpacity(.8),
            ColorManager.primary,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      padding: const EdgeInsets.all(20).copyWith(top: 38),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildHeader(context),
          const SizedBox(height: 20),
          _buildBalanceHeader(context),
          const SizedBox(height: 8),
          _buildBalanceAmount(context),
          const SizedBox(height: 8),
          _buildPageIndicator(),
          const SizedBox(height: 20),
          _buildActionButtons(showcaseItems),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          spacing: 8,
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(
                'https://media.licdn.com/dms/image/v2/D4D03AQHi6PDVA709Gg/profile-displayphoto-shrink_200_200/profile-displayphoto-shrink_200_200/0/1728818086498?e=2147483647&v=beta&t=XLIpQlRHh6fsoC8HhiwV8caJikXVec_Jo9VPBdcKF6o',
              ),
            ),
            Text(
              "Welcome Emmanuel",
              style: FontManager.getTextStyle(
                fontSize: 14.font(context),
                fontWeight: FontManager.medium,
                color: ColorManager.white,
              ),
            ),
          ],
        ),
        SizedBox(
          width: 30,
          height: 30,
          child: IconButton(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: ColorManager.secondary,
            ),
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.notifications_none,
              color: ColorManager.primary,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: [
        SvgPicture.asset(AssetManager.instance.gbp, fit: BoxFit.cover),
        Text(
          "GBP Balance",
          style: FontManager.getTextStyle(
            fontSize: 16.font(context),
            fontWeight: FontManager.bold,
            color: ColorManager.white,
          ),
        ),
        Icon(
          Icons.visibility_off_outlined,
          color: Colors.white,
          size: 10.px(context),
        ),
      ],
    );
  }

  Widget _buildBalanceAmount(BuildContext context) {
    return Text(
      "£0.00",
      style: FontManager.getTextStyle(
        color: ColorManager.white,
        fontSize: 36.font(context),
        fontWeight: FontManager.bold,
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        5,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: index == 0 ? 8 : 6,
          height: index == 0 ? 8 : 6,
          decoration: BoxDecoration(
            color: index == 0 ? ColorManager.white : ColorManager.secondary,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(List<Map<String, dynamic>> items) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 8,
        children: items
            .map(
              (item) => _buildShowcase(
                key: item['key'],
                title: item['title'],
                description: item['desc'],
                child: _buildActionButton(item['icon'], item['label']),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildShowcase({
    required GlobalKey key,
    required String title,
    required String description,
    required Widget child,
  }) {
    return Showcase(
      key: key,
      toolTipMargin: 30,
      title: title,
      description: description,
      showArrow: true,
      descTextStyle: FontManager.getTextStyle(
        fontSize: 16,
        color: ColorManager.textSecondary,
      ),
      titleTextStyle: FontManager.getTextStyle(
        fontSize: 20,
        color: ColorManager.secondaryBase500,
        fontWeight: FontManager.bold,
      ),
      descriptionPadding: const EdgeInsets.symmetric(vertical: 12),
      titlePadding: const EdgeInsets.symmetric(
        horizontal: 24,
      ).copyWith(top: 12),
      tooltipPadding: const EdgeInsets.all(16),
      tooltipActionConfig: const TooltipActionConfig(
        alignment: MainAxisAlignment.spaceBetween,
      ),
      tooltipActions: [
        TooltipActionButton(
          type: TooltipDefaultActionType.previous,
          name: 'Prev',
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          textStyle: FontManager.getTextStyle(
            color: ColorManager.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        TooltipActionButton(
          type: TooltipDefaultActionType.next,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          textStyle: FontManager.getTextStyle(
            color: ColorManager.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
      targetBorderRadius: BorderRadius.circular(100),
      tooltipBorderRadius: BorderRadius.circular(16),
      child: child,
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: ColorManager.secondary),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        spacing: 4,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          if (label.isNotEmpty)
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
        ],
      ),
    );
  }
}
