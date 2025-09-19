import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';

abstract interface class CurrencyRepository {
  Future<void> init();

  Stream<Currency> get currencyStream;

  Currency get currentCurrency;

  Future<void> setCurrency(Currency currency);

  void dispose();
}
