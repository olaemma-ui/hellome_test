import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/core/utils/asset_manager.dart';
import 'package:hellome_test/objects/payment_option.dart';
import 'package:hellome_test/presentation/widgets/app_bar/custom_appbar.dart';
import 'package:hellome_test/presentation/widgets/payment_card.dart';
import 'package:hellome_test/router/route_names.dart';

class PaymentType extends StatelessWidget {
  const PaymentType({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PaymentOption> paymentOptions = [
      PaymentOption(
        backgroundColor: ColorManager.white,
        borderColor: ColorManager.primary.withOpacity(.4),
        iconPath: AssetManager.instance.local,
        title: 'Local',
        subtitle: 'GBP → GBP (Fast Payment)',
        description:
            'Need to make a local payment? Select this option for fast, secure transfers within your country!',
        subtitleColor: Colors.blue,
      ),
      PaymentOption(
        backgroundColor: ColorManager.white,
        borderColor: ColorManager.primary.withOpacity(.4),
        iconPath: AssetManager.instance.international,
        title: 'International',
        subtitle: '',
        description:
            'Send money to your friends or family overseas effortlessly! Choose this option for quick and reliable international transfers.',
        subtitleColor: Colors.transparent,
      ),
      PaymentOption(
        backgroundColor: ColorManager.white,
        borderColor: ColorManager.primary.withOpacity(.4),
        iconPath: AssetManager.instance.link,
        title: 'Payment Link',
        subtitle: '',
        description: 'Create a payment link, for fast and secure transaction',
        subtitleColor: Colors.transparent,
      ),
      PaymentOption(
        backgroundColor: ColorManager.white,
        borderColor: ColorManager.primary.withOpacity(.4),
        iconPath: AssetManager.instance.friends,
        title: 'HelloMe Money Friends',
        subtitle: '',
        description: 'Send money to your friends on HelloMe Money using tags',
        subtitleColor: Colors.transparent,
      ),
    ];

    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, toolbarHeight: 5),
      body: Column(
        children: [
          CustomAppbar(title: 'Send Money'),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'Select an option below:',
              style: FontManager.getTextStyle(
                fontSize: 16,
                fontWeight: FontManager.medium,
                color: ColorManager.primary,
              ),
            ),
          ),
          const SizedBox(height: 24),

          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 cards per row
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.65, //] Adjust height/width ratio
              ),
              itemCount: paymentOptions.length,
              itemBuilder: (context, index) {
                final option = paymentOptions[index];
                return GestureDetector(
                  onTap: () {
                    context.push(AppRoutes.currencyExcapge.path);
                  },
                  child: PaymentCard(option: option),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
