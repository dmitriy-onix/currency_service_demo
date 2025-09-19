import 'package:flutter/material.dart';

import 'package:currency_service_demo/features/currency/domain/entities/currency_amount.dart';

class AmountDisplayContainer extends StatelessWidget {
  final CurrencyAmount amount;

  const AmountDisplayContainer({
    required this.amount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Display Value: ${amount.displayValue}'),
          Text('Formatted Value: ${amount.formattedValue}'),
          Text('Raw String Value: ${amount.rawStringValue}'),
          Text('Double Value: ${amount.doubleValue}'),
          Text('Decimal Amount: ${amount.amount}'),
          Text('Currency Code: ${amount.currencyCode}'),
          Text('Currency Symbol: ${amount.currencySymbol}'),
          Text('Minor Units: ${amount.minorUnits}'),
        ],
      ),
    );
  }
}