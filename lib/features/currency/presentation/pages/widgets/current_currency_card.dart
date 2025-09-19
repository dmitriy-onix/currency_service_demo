import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_event.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CurrentCurrencyCard extends StatelessWidget {
  const CurrentCurrencyCard({super.key});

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
                  'Current Currency',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Code: ${state.amount.currency.code}'),
                    Text('Symbol: ${state.amount.currency.symbol}'),
                    Text('Name: ${state.amount.currency.name}'),
                    Text('Decimal Places: ${state.amount.currency.decimalPlaces}'),
                    Text('Symbol at Start: ${state.amount.currency.symbolAtStart}'),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _blocOf(context).add(
                          const CurrencyBlocEvent.setCurrency(Currency.uah),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: state.amount.currency == Currency.uah
                              ? Colors.blue
                              : null,
                        ),
                        child: const Text('UAH'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _blocOf(context).add(
                          const CurrencyBlocEvent.setCurrency(Currency.usd),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: state.amount.currency == Currency.usd
                              ? Colors.blue
                              : null,
                        ),
                        child: const Text('USD'),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  CurrencyBloc _blocOf(BuildContext context) => context.read<CurrencyBloc>();
}
