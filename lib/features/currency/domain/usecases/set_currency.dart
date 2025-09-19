import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:currency_service_demo/features/currency/domain/repositories/currency_repository.dart';

class SetCurrency {
  final CurrencyRepository repository;

  SetCurrency(this.repository);

  Future<void> call(Currency currency) async {
    await repository.setCurrency(currency);
  }
}
