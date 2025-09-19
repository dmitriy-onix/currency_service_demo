import 'package:currency_service_demo/core/errors/currency_exceptions.dart';
import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

class CurrencyAmount extends Equatable {
  final Decimal _amount;
  final Currency currency;

  const CurrencyAmount._({required Decimal amount, required this.currency})
    : _amount = amount;

  factory CurrencyAmount({required num value, required Currency currency}) {
    final decimal = Decimal.parse(value.toString());
    return CurrencyAmount._(amount: decimal, currency: currency);
  }

  factory CurrencyAmount.fromDecimal({
    required Decimal amount,
    required Currency currency,
  }) {
    return CurrencyAmount._(amount: amount, currency: currency);
  }

  factory CurrencyAmount.empty({Currency currency = Currency.uah}) {
    return CurrencyAmount._(amount: Decimal.zero, currency: currency);
  }

  factory CurrencyAmount.fromMinorUnits({
    required int minorUnits,
    required Currency currency,
  }) {
    final divisor = Decimal.fromInt(_getMultiplier(currency.decimalPlaces));
    final amount = (Decimal.fromInt(minorUnits) / divisor).toDecimal();
    return CurrencyAmount._(amount: amount, currency: currency);
  }

  factory CurrencyAmount.fromString({
    required String value,
    Currency currency = Currency.uah,
  }) {
    try {
      final cleanValue = value.replaceAll(RegExp('[^0-9.-]'), '');
      if (cleanValue.isEmpty) {
        return CurrencyAmount.empty(currency: currency);
      }

      final decimal = Decimal.parse(cleanValue);
      return CurrencyAmount._(amount: decimal, currency: currency);
    } catch (e) {
      throw CurrencyParseException(value);
    }
  }

  static int _getMultiplier(int decimalPlaces) {
    return List.generate(
      decimalPlaces,
      (index) => 10,
    ).fold(1, (prev, element) => prev * element);
  }

  Decimal get amount => _amount;

  double get value => _amount.toDouble();

  int get minorUnits {
    final multiplier = Decimal.fromInt(_getMultiplier(currency.decimalPlaces));
    return (_amount * multiplier).round().toBigInt().toInt();
  }

  String get formattedValue {
    final format = NumberFormat(
      '#,##0.${'0' * currency.decimalPlaces}',
      'en_US',
    );
    return format.format(_amount.toDouble());
  }

  String get displayValue {
    final formatted = formattedValue;
    return currency.symbolAtStart
        ? '${currency.symbol}$formatted'
        : '$formatted${currency.symbol}';
  }

  String get rawStringValue => _amount.toString();

  double get doubleValue => _amount.toDouble();

  String get currencyCode => currency.code;

  String get currencySymbol => currency.symbol;

  CurrencyAmount copyWith({num? value, Decimal? amount, Currency? currency}) {
    if (value != null) {
      return CurrencyAmount(value: value, currency: currency ?? this.currency);
    }
    if (amount != null) {
      return CurrencyAmount._(
        amount: amount,
        currency: currency ?? this.currency,
      );
    }
    if (currency != null) {
      return CurrencyAmount._(amount: _amount, currency: currency);
    }
    return this;
  }

  void _checkSameCurrency(CurrencyAmount other, String operation) {
    if (currency != other.currency) {
      throw CurrencyMismatchException(
        operation,
        currency.code,
        other.currency.code,
      );
    }
  }

  CurrencyAmount operator +(CurrencyAmount other) {
    _checkSameCurrency(other, 'addition');
    return CurrencyAmount.fromDecimal(
      amount: _amount + other._amount,
      currency: currency,
    );
  }

  CurrencyAmount operator -(CurrencyAmount other) {
    _checkSameCurrency(other, 'subtraction');
    return CurrencyAmount.fromDecimal(
      amount: _amount - other._amount,
      currency: currency,
    );
  }

  CurrencyAmount operator *(num multiplier) {
    final multiplierDecimal = Decimal.parse(multiplier.toString());
    return CurrencyAmount.fromDecimal(
      amount: _amount * multiplierDecimal,
      currency: currency,
    );
  }

  CurrencyAmount operator /(num divisor) {
    if (divisor == 0) {
      throw const DivisionByZeroException();
    }
    final divisorDecimal = Decimal.parse(divisor.toString());
    final result = (_amount / divisorDecimal).toDecimal();
    return CurrencyAmount.fromDecimal(amount: result, currency: currency);
  }

  CurrencyAmount operator -() {
    return CurrencyAmount.fromDecimal(amount: -_amount, currency: currency);
  }

  bool operator <(CurrencyAmount other) {
    _checkSameCurrency(other, 'comparison');
    return _amount < other._amount;
  }

  bool operator >(CurrencyAmount other) {
    _checkSameCurrency(other, 'comparison');
    return _amount > other._amount;
  }

  bool operator <=(CurrencyAmount other) {
    _checkSameCurrency(other, 'comparison');
    return _amount <= other._amount;
  }

  bool operator >=(CurrencyAmount other) {
    _checkSameCurrency(other, 'comparison');
    return _amount >= other._amount;
  }

  @override
  String toString() => displayValue;

  @override
  List<Object?> get props => [_amount, currency];
}
