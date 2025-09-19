import 'package:currency_service_demo/arch/domain/result/result.dart';
import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';

abstract interface class CurrencyLocalDataSource {
  Future<void> setCurrency(Currency currency);

  Future<Result<Currency>> getCurrency();
}
