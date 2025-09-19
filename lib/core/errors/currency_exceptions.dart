class CurrencyException implements Exception {
  final String message;

  const CurrencyException(this.message);

  @override
  String toString() => 'CurrencyException: $message';
}

class CurrencyParseException extends CurrencyException {
  final String value;

  const CurrencyParseException(this.value)
      : super('Failed to parse currency value: $value');
}

class CurrencyMismatchException extends CurrencyException {
  final String operation;
  final String currency1;
  final String currency2;

  const CurrencyMismatchException(this.operation, this.currency1, this.currency2)
      : super('Cannot perform $operation on different currencies: $currency1 and $currency2');
}

class DivisionByZeroException extends CurrencyException {
  const DivisionByZeroException() : super('Cannot divide by zero');
}