import 'package:currency_service_demo/arch/bloc/base_bloc/base_bloc_state.dart';
import 'package:currency_service_demo/arch/domain/failure/failure.dart';
import 'package:currency_service_demo/di/service_locator.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/get_current_currency.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/set_currency.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/watch_currency.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_event.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_sr.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_state.dart';
import 'package:currency_service_demo/features/currency/presentation/pages/widgets/amount_demo_card.dart';
import 'package:currency_service_demo/features/currency/presentation/pages/widgets/current_currency_card.dart';
import 'package:currency_service_demo/features/currency/presentation/pages/widgets/operations_demo_card.dart';
import 'package:flutter/material.dart';

class CurrencyDemoPage extends StatefulWidget {
  const CurrencyDemoPage({super.key});

  @override
  State<CurrencyDemoPage> createState() => _CurrencyDemoPageState();
}

class _CurrencyDemoPageState
    extends
        BaseState<
          CurrencyBlocState,
          CurrencyBloc,
          CurrencyBlocSR,
          CurrencyDemoPage
        > {
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget buildWidget(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Service Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CurrentCurrencyCard(),
              const SizedBox(height: 16),
              AmountDemoCard(
                amountController: _amountController,
                onAmountChanged: _onAmountChanged,
              ),
              const SizedBox(height: 16),
              const OperationsDemoCard(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  CurrencyBloc createBloc() => CurrencyBloc(
    getIt<GetCurrentCurrency>(),
    getIt<SetCurrency>(),
    getIt<WatchCurrency>(),
  );

  @override
  void onBlocCreated(BuildContext context, CurrencyBloc bloc) {
    bloc.add(const CurrencyBlocEvent.init());
    super.onBlocCreated(context, bloc);
  }

  @override
  void onSR(BuildContext context, CurrencyBlocSR sr) {
    sr.when(
      showOperationResult: (result, operation) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(operation),
            content: Text('Result: ${result.displayValue}'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      },
      initFields: (value) {
        _amountController.text = value;
      },
    );
    super.onSR(context, sr);
  }

  @override
  void onFailure(BuildContext context, Failure failure) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Operation failed'),
        backgroundColor: Colors.red,
      ),
    );
    super.onFailure(context, failure);
  }

  void _onAmountChanged(BuildContext context, String value) {
    _amountController.text = value;
    blocOf(context).add(CurrencyBlocEvent.updateAmount(value));
  }
}
