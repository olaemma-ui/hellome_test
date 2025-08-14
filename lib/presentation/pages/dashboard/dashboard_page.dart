import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/presentation/widgets/balance_card.dart';
import 'package:hellome_test/presentation/widgets/carousel_banking.dart';
import 'package:hellome_test/presentation/widgets/cutom_icons/failed_transaction_icon.dart';
import 'package:hellome_test/presentation/widgets/navigation/bottom_navigation/bottom_navigation.dart';
import 'package:hellome_test/presentation/widgets/navigation/bottom_navigation/bottom_navigation_bloc.dart';
import 'package:hellome_test/presentation/widgets/transaction_items.dart';
import 'package:hellome_test/router/route_names.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:showcaseview/showcaseview.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Showcase keys
  final GlobalKey _sendButtonKey = GlobalKey();
  final GlobalKey _accountDetailsKey = GlobalKey();
  final GlobalKey _addFundsKey = GlobalKey();
  final GlobalKey _conversionKey = GlobalKey();
  final GlobalKey _moreKey = GlobalKey();
  final GlobalKey _settingsKey = GlobalKey();
  final GlobalKey _transactionKey = GlobalKey();
  final GlobalKey _dashboardKey = GlobalKey();
  final GlobalKey _profileKey = GlobalKey();

  bool _didShowCaseRun = false;

  @override
  void initState() {
    super.initState();

    // Start showcase after first frame when ShowCaseWidget is in the tree
  }

  @override
  Widget build(BuildContext context) {
    return ShowCaseWidget(
      autoPlayDelay: const Duration(seconds: 3),
      onStart: (index, key) => log('Showcase started: $index, $key'),
      builder: (context) {
        return BlocBuilder<NavigationBloc, NavigationState>(
          bloc: context.read<NavigationBloc>(),
          builder: (context, state) {
            if (!_didShowCaseRun) {
              _didShowCaseRun = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ShowCaseWidget.of(context).startShowCase([
                  _sendButtonKey,
                  _accountDetailsKey,
                  _addFundsKey,
                  _conversionKey,
                  _moreKey,
                  _transactionKey,
                  _settingsKey,
                  _profileKey,
                ]);
              });
            }

            return Scaffold(
              backgroundColor: ColorManager.background,
              body: Column(
                children: [
                  BalanceCard(
                    accountDetailsKey: _accountDetailsKey,
                    addFundsKey: _addFundsKey,
                    conversionKey: _conversionKey,
                    moreKey: _moreKey,
                  ),
                  const SizedBox(height: 16),
                  const BankingCarousel(),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Transactions',
                          style: FontManager.getTextStyle(
                            fontSize: 16,
                            color: ColorManager.secondaryBase,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Row(
                            children: [
                              Text(
                                'View all',
                                style: FontManager.getTextStyle(
                                  fontSize: 14,
                                  color: ColorManager.primary,
                                ),
                              ),
                              const Icon(
                                CupertinoIcons.arrow_right,
                                size: 14,
                                color: ColorManager.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 5,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) {
                        return TransactionItem(
                          iconWidget: FailedTransactionIcon(),
                          iconBgColor: ColorManager.primary,
                          title: "Currency conversion",
                          date: "17 Feb 2025",
                          time: "12:02pm",
                          amount: "£240.00",
                          status: "Declined",
                        );
                      },
                    ),
                  ),
                ],
              ),
              floatingActionButton: Showcase(
                toolTipMargin: 30,
                key: _sendButtonKey,
                title: 'Send',
                description:
                    'Tap to send money to anyone, instantly.'
                    'Fast and secure — whether local or international.',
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
                descriptionPadding: EdgeInsets.symmetric(vertical: 12),
                titlePadding: EdgeInsets.symmetric(
                  horizontal: 24,
                ).copyWith(top: 12),
                tooltipPadding: EdgeInsets.all(16),

                tooltipActionConfig: TooltipActionConfig(
                  alignment: MainAxisAlignment.end,
                ),
                blurValue: 2,
                overlayColor: Colors.black,
                tooltipActions: [
                  // TooltipActionButton(type: TooltipDefaultActionType.next),
                  TooltipActionButton(
                    type: TooltipDefaultActionType.next,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    textStyle: FontManager.getTextStyle(
                      color: ColorManager.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    // onTap: () {
                    //   ShowCaseWidget.of(context).next();
                    // },
                  ),
                ],
                targetBorderRadius: BorderRadius.circular(100),
                tooltipBorderRadius: BorderRadius.circular(16),
                child: FloatingActionButton(
                  onPressed: () => context.push(AppRoutes.paymentType.path),
                  backgroundColor: ColorManager.white,
                  elevation: 0,
                  shape: const CircleBorder(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorManager.primary,
                      shape: BoxShape.circle,
                    ),
                    height: 48,
                    width: 48,
                    child: const Icon(
                      LucideIcons.send,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
              bottomNavigationBar: DecoratedBox(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: ColorManager.gray.withOpacity(.1),
                      blurRadius: 10,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: CustomBottomNavBar(
                  onFabPressed: () {},
                  items: [
                    NavItem(
                      icon: LucideIcons.house,
                      label: "Dashboard",
                      key: _dashboardKey,
                      title: '',
                      description: '',
                    ),
                    NavItem(
                      icon: LucideIcons.walletCards,
                      label: "Transactions",
                      key: _transactionKey,
                      title: 'Transactions',
                      description:
                          'Keep track of your money Here you can view '
                          'all your transaction history, transfers, top-ups, conversions, and more.',
                    ),
                    NavItem(
                      icon: LucideIcons.settings,
                      label: "Settings",
                      key: _settingsKey,
                      description:
                          'Manage your account.Tap here to adjust preferences, '
                          'change security settings, or manage notifications.',
                      title: 'Settings',
                    ),
                    NavItem(
                      icon: LucideIcons.user,
                      label: "Profile",
                      key: _profileKey,
                      title: 'Profile',
                      isLast: true,
                      description:
                          'Your personal info Review and update your '
                          'name, email, ID documents, and other personal details.',
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
