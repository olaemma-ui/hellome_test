import 'package:hellome_test/router/route_obj.dart';

abstract class AppRoutes {
  static get dashboard => RouteDeclaration(name: 'Dashboard', path: '/');
  static get paymentType => RouteDeclaration(name: 'Payment Type', path: '/payment_type');
  static get currencyExcapge => RouteDeclaration(name: 'Currency Exchange', path: '/currency_exchange');
  static get chooseBeneficiary => RouteDeclaration(name: 'Choose Beneficiary', path: '/choose_beneficiary');
}
