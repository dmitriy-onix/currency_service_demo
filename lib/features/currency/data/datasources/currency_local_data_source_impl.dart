import 'package:currency_service_demo/arch/domain/result/result.dart';
import 'package:currency_service_demo/data/source/preferences_source/preferences_source.dart';
import 'package:currency_service_demo/features/currency/data/datasources/currency_local_data_source.dart';
import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';

class CurrencyLocalDataSourceImpl implements CurrencyLocalDataSource {
  final PreferencesSource _preferencesSource;

  CurrencyLocalDataSourceImpl(this._preferencesSource);

  @override
  Future<Result<Currency>> getCurrency() async {
    try {
      final currencyCode = await _preferencesSource.getCurrency();
      if (currencyCode == null) {
        return Result.ok(Currency.defaultCurrency);
      }
      return Result.ok(Currency.fromString(currencyCode));
    } catch (e) {
      return Result.error(error: Exception('Failed to get currency: $e'));
    }
  }

  @override
  Future<void> setCurrency(Currency currency) async {
    await _preferencesSource.setCurrency(currency.code);
  }
}
