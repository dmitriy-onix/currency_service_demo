import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:currency_service_demo/features/currency/domain/entities/currency_amount.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_state.dart';
import 'package:currency_service_demo/features/currency/presentation/pages/widgets/amount_display_container.dart';

class AmountDemoCard extends StatelessWidget {
  final TextEditingController amountController;
  final void Function(BuildContext, String) onAmountChanged;

  const AmountDemoCard({
    required this.amountController,
    required this.onAmountChanged,
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<CurrencyBloc, CurrencyBlocState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Amount Demo',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: amountController,
                  decoration: InputDecoration(
                    labelText: 'Enter amount',
                    border: const OutlineInputBorder(),
                    prefixText: state.amount.currency.symbol,
                    helperText: 'Amount will be automatically formatted',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    CurrencyTextInputFormatter.currency(
                      locale: 'en_US',
                      decimalDigits: state.amount.currency.decimalPlaces,
                      symbol: '',
                    ),
                  ],
                  onChanged: (value) => onAmountChanged(context, value),
                ),
                const SizedBox(height: 16),
                AmountDisplayContainer(amount: state.amount),
              ],
            );
          },
        ),
      ),
    );
  }
}

