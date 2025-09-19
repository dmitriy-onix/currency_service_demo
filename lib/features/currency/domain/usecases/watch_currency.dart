import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:currency_service_demo/features/currency/domain/repositories/currency_repository.dart';

class WatchCurrency {
  final CurrencyRepository repository;

  WatchCurrency(this.repository);

  Stream<Currency> call() => repository.currencyStream;
}
