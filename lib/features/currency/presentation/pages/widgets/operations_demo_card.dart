import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OperationsDemoCard extends StatelessWidget {
  const OperationsDemoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Operations Demo',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text('Try mathematical operations with the current amount:'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () => _blocOf(
                    context,
                  ).add(const CurrencyBlocEvent.multiplyAmount(2)),
                  child: const Text('× 2'),
                ),
                ElevatedButton(
                  onPressed: () => _blocOf(
                    context,
                  ).add(const CurrencyBlocEvent.divideAmount(2)),
                  child: const Text('÷ 2'),
                ),
                ElevatedButton(
                  onPressed: () => _blocOf(
                    context,
                  ).add(const CurrencyBlocEvent.addAmount(50)),
                  child: const Text('+ 50'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  CurrencyBloc _blocOf(BuildContext context) => context.read<CurrencyBloc>();
}
