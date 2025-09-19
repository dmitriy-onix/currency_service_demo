/// Custom exception for currency-related operations
abstract class CurrencyException implements Exception {
  const CurrencyException(this.message);

  final String message;

  @override
  String toString() => 'CurrencyException: $message';
}

/// Thrown when trying to perform operations on different currencies
class CurrencyMismatchException extends CurrencyException {
  const CurrencyMismatchException(String operation, String currency1, String currency2)
      : super('Cannot perform $operation on different currencies: $currency1 and $currency2');
}

/// Thrown when division by zero is attempted
class DivisionByZeroException extends CurrencyException {
  const DivisionByZeroException() : super('Cannot divide currency amount by zero');
}

/// Thrown when currency parsing fails
class CurrencyParseException extends CurrencyException {
  const CurrencyParseException(String value)
      : super('Failed to parse currency value: $value');
}

/// Thrown when storage operations fail
class StorageException implements Exception {
  const StorageException(this.message, [this.originalError]);

  final String message;
  final Object? originalError;

  @override
  String toString() => 'StorageException: $message${originalError != null ? ' (${originalError.toString()})' : ''}';
}