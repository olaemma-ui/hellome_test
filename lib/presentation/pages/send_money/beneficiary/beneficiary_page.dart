import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/core/utils/asset_manager.dart';
import 'package:hellome_test/objects/beneficiary_obj.dart';
import 'package:hellome_test/presentation/widgets/app_bar/custom_appbar.dart';
import 'package:hellome_test/presentation/widgets/list_tile_widget.dart';

class BeneficiaryPage extends StatelessWidget {
  const BeneficiaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<BeneficiaryObj> beneficiaries = [
      BeneficiaryObj(
        initials: "SJ",
        name: "Samad Julius",
        account: "8106673596",
        bank: "Kuda",
        flagAsset: AssetManager.instance.ngn,
      ),
      BeneficiaryObj(
        initials: "SJ",
        name: "Samad Julius",
        account: "8106673596",
        bank: "Netbank",
        flagAsset: AssetManager.instance.gbp,
      ),
      BeneficiaryObj(
        initials: "SJ",
        name: "Samad Julius",
        account: "8106673596",
        bank: "Netbank",
        flagAsset: AssetManager.instance.usd,
      ),
      BeneficiaryObj(
        initials: "SJ",
        name: "Samad Julius",
        account: "8106673596",
        bank: "Netbank",
        flagAsset: AssetManager.instance.gbp,
      ),
      BeneficiaryObj(
        initials: "SJ",
        name: "Samad Julius",
        account: "8106673596",
        bank: "Netbank",
        flagAsset: AssetManager.instance.ngn,
      ),
      BeneficiaryObj(
        initials: "SJ",
        name: "Samad Julius",
        account: "8106673596",
        bank: "Netbank",
        flagAsset: AssetManager.instance.usd,
      ),
      BeneficiaryObj(
        initials: "SJ",
        name: "Samad Julius",
        account: "8106673596",
        bank: "Netbank",
        flagAsset: AssetManager.instance.gbp,
      ),
    ];
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, toolbarHeight: 5),
      backgroundColor: ColorManager.grayFaded,
      body: Column(
        children: [
          CustomAppbar(title: 'Choose Beneficiary', onBackPressed: context.pop),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(16),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: ColorManager.gray300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      spacing: 8,
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: ColorManager.primary,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: ColorManager.white),
                          ),
                          child: Icon(
                            Icons.add_rounded,
                            color: ColorManager.white,
                            size: 20,
                          ),
                        ),
                        Text(
                          'Add new Beneficiary',
                          style: FontManager.getTextStyle(
                            color: ColorManager.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        CupertinoIcons.search,
                        size: 16,
                        color: ColorManager.textDefault,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: ColorManager.gray.withOpacity(.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: ColorManager.gray.withOpacity(.3),
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      hintText: 'Search Saved Beneficiaries',
                    ),
                    style: FontManager.getTextStyle(),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: beneficiaries.length,
                    itemBuilder: (context, index) {
                      final beneficiary = beneficiaries[index];
                      final bool isEven = index % 2 == 1;
                      return ListTileWidget(
                        color: isEven
                            ? ColorManager.primary50
                            : ColorManager.white,
                        initials: beneficiary.initials,
                        name: beneficiary.name,
                        bank: beneficiary.bank,
                        account: beneficiary.account,
                        flag: beneficiary.flagAsset,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextButton(
          style: TextButton.styleFrom(backgroundColor: ColorManager.primary50),
          onPressed: () {},
          child: Text(
            'View Saved Beneficiaries',
            style: FontManager.getTextStyle(
              color: ColorManager.primary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
