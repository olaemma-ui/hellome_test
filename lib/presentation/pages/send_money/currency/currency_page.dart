import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/core/utils/asset_manager.dart';
import 'package:hellome_test/objects/exchange_rate.dart';
import 'package:hellome_test/presentation/widgets/app_bar/custom_appbar.dart';
import 'package:hellome_test/presentation/widgets/exchange_rate/exchange_rate_card.dart';
import 'package:hellome_test/presentation/widgets/exchange_rate/recipient_card.dart';
import 'package:hellome_test/presentation/widgets/exchange_rate/sending_card.dart';
import 'package:hellome_test/presentation/widgets/navigation/tabs/custom_tabbar.dart';
import 'package:hellome_test/router/route_names.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'tabs/fee_tab.dart';

class CurrencyPage extends StatelessWidget {
  const CurrencyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final exchangeRates = [
      ExchangeRate(
        fromFlag: AssetManager.instance.gbp,
        fromCurrency: "£1",
        toFlag: AssetManager.instance.ngn,
        toCurrency: "₦",
        rate: "2090",
      ),
      ExchangeRate(
        fromFlag: AssetManager.instance.gbp,
        fromCurrency: "£1",
        toFlag: AssetManager.instance.eur,
        toCurrency: "€",
        rate: "1.19",
      ),
      ExchangeRate(
        fromFlag: AssetManager.instance.gbp,
        fromCurrency: "£1",
        toFlag: AssetManager.instance.usd,
        toCurrency: "\$",
        rate: "1.25",
      ),
    ];
    final sendingInfo = SendingInfo(
      balance: "£24,624.00",
      currencyFlag: AssetManager.instance.gbp,
      currencyCode: "GBP",
      amountController: TextEditingController(text: '0.00'),
    );

    final recipientInfo = RecipientInfo(
      currencyFlag: AssetManager.instance.gbp,
      currencyCode: "GBP",
      amountController: TextEditingController(text: '0.00'),
    );
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, toolbarHeight: 5),
      backgroundColor: ColorManager.grayFaded,
      body: Column(
        children: [
          CustomAppbar(
            title: 'Send Money',
            onBackPressed: () {
              context.pop();
            },
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

              child: Column(
                children: [
                  SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 8,
                      children: exchangeRates
                          .map((rate) => ExchangeRateCard(exchangeRate: rate))
                          .toList(),
                    ),
                  ),
                  SendingCard(sendingInfo: sendingInfo),
                  const SizedBox(height: 8),
                  RecipientCard(recipientInfo: recipientInfo),
                  const SizedBox(height: 16),
                  Center(
                    child: Text(
                      '1 GBP = 2203.12 NGN',
                      style: FontManager.getTextStyle(
                        fontSize: 16,
                        fontWeight: FontManager.medium,
                        color: ColorManager.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    readOnly: true,
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    decoration: InputDecoration(
                      suffixIcon: Icon(
                        CupertinoIcons.chevron_down,
                        size: 16,
                        color: ColorManager.textDefault,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: ColorManager.gray.withOpacity(.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: ColorManager.gray.withOpacity(.3),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    style: FontManager.getTextStyle(),
                    keyboardType: TextInputType.number,
                    initialValue: 'Choose delivery method',
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: SlidingPillTabs(
                      tabs: ["Fee", "No Fee"],
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: FeeTab(
                            discount: '0.00',
                            payableAmount: '504.00',
                            fee: '4.00',
                          ),
                        ),
                        Center(child: Text("No Fee content")),
                      ],
                      onChanged: (index) {
                        print("Selected tab: $index");
                      },
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: ColorManager.secondaryBase500,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(16),
                      ),
                    ),
                    child: Row(
                      spacing: 8,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AssetManager.instance.ecommerce,
                          width: 24,
                          height: 24,
                        ),
                        Text(
                          'Use Promo Credit',
                          style: FontManager.getTextStyle(
                            color: ColorManager.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextButton(
          onPressed: () {
            context.push(AppRoutes.chooseBeneficiary.path);
          },
          child: Text(
            'Next',
            style: FontManager.getTextStyle(
              color: ColorManager.white,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
