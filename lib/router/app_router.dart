import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hellome_test/presentation/pages/dashboard/dashboard_page.dart';
import 'package:hellome_test/presentation/pages/send_money/beneficiary/beneficiary_page.dart';
import 'package:hellome_test/presentation/pages/send_money/currency/currency_page.dart';
import 'package:hellome_test/presentation/pages/send_money/payment_type/payment_type.dart';
import 'package:hellome_test/presentation/widgets/navigation/bottom_navigation/bottom_navigation_bloc.dart';
import 'package:hellome_test/router/route_names.dart';

abstract class AppRouter {
  static final routes = GoRouter(
    initialLocation: AppRoutes.dashboard.path,
    routes: [
      GoRoute(
        path: AppRoutes.dashboard.path,
        name: AppRoutes.dashboard.name,
        pageBuilder: (context, state) => _cupertinoPage(
          BlocProvider(
            create: (_) => NavigationBloc(),
            child: DashboardPage(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.paymentType.path,
        name: AppRoutes.paymentType.name,
        pageBuilder: (context, state) => _cupertinoPage(PaymentType()),
      ),
      GoRoute(
        path: AppRoutes.currencyExcapge.path,
        name: AppRoutes.currencyExcapge.name,
        pageBuilder: (context, state) => _cupertinoPage(CurrencyPage()),
      ),
      GoRoute(
        path: AppRoutes.chooseBeneficiary.path,
        name: AppRoutes.chooseBeneficiary.name,
        pageBuilder: (context, state) => _cupertinoPage(BeneficiaryPage()),
      ),
    ],
  );

  static CustomTransitionPage _cupertinoPage(Widget child) {
    return CustomTransitionPage(
      child: child,
      transitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return CupertinoPageTransition(
          primaryRouteAnimation: animation,
          secondaryRouteAnimation: secondaryAnimation,
          linearTransition: true,
          child: child,
        );
      },
    );
  }
}
