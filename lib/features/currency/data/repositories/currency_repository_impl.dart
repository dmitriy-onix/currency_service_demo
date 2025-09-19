import 'dart:async';

import 'package:currency_service_demo/core/errors/currency_exceptions.dart';
import 'package:currency_service_demo/features/currency/data/datasources/currency_local_data_source.dart';
import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:currency_service_demo/features/currency/domain/repositories/currency_repository.dart';

class CurrencyRepositoryImpl implements CurrencyRepository {
  final CurrencyLocalDataSource _localDataSource;
  final StreamController<Currency> _currencyController;
  Currency _currentCurrency;

  CurrencyRepositoryImpl(this._localDataSource)
    : _currencyController = StreamController<Currency>.broadcast(),
      _currentCurrency = Currency.defaultCurrency;

  @override
  Stream<Currency> get currencyStream => _currencyController.stream;

  @override
  Currency get currentCurrency => _currentCurrency;

  @override
  Future<void> init() async {
    final result = await _localDataSource.getCurrency();

    result.when(
      ok: (currency) {
        _currentCurrency = currency;
        if (!_currencyController.isClosed) {
          _currencyController.add(_currentCurrency);
        }
      },
      error: (error) {
        _currentCurrency = Currency.defaultCurrency;
        if (!_currencyController.isClosed) {
          _currencyController.add(_currentCurrency);
        }
      },
    );
  }

  @override
  Future<void> setCurrency(Currency currency) async {
    try {
      _currentCurrency = currency;

      await _localDataSource.setCurrency(currency);

      if (!_currencyController.isClosed) {
        _currencyController.add(_currentCurrency);
      }
    } catch (e) {
      throw CurrencyException('Failed to save currency preference: $e');
    }
  }

  @override
  void dispose() {
    _currencyController.close();
  }
}
