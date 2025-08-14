import 'package:flutter/widgets.dart';

class ExchangeRate {
  final String fromFlag;
  final String fromCurrency;
  final String toFlag;
  final String toCurrency;
  final String rate;

  ExchangeRate({
    required this.fromFlag,
    required this.fromCurrency,
    required this.toFlag,
    required this.toCurrency,
    required this.rate,
  });
}

class SendingInfo {
  final String balance;
  final String currencyFlag;
  final String currencyCode;
  final TextEditingController amountController;

  SendingInfo({
    required this.balance,
    required this.currencyFlag,
    required this.currencyCode,
    required this.amountController,
  });
}

class RecipientInfo {
  final String currencyFlag;
  final String currencyCode;
  final TextEditingController amountController;
  RecipientInfo({
    required this.currencyFlag,
    required this.currencyCode,

    required this.amountController,
  });
}
