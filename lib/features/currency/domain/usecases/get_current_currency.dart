import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:currency_service_demo/features/currency/domain/repositories/currency_repository.dart';

class GetCurrentCurrency {
  final CurrencyRepository repository;

  GetCurrentCurrency(this.repository);

  Currency call() => repository.currentCurrency;
}
