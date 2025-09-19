enum Currency {
  uah,
  usd;

  static Currency get defaultCurrency => Currency.uah;

  static Currency fromString(String? value) {
    if (value == null) return defaultCurrency;

    switch (value.toLowerCase()) {
      case 'uah':
        return Currency.uah;
      case 'usd':
        return Currency.usd;
      default:
        return defaultCurrency;
    }
  }

  String get code {
    switch (this) {
      case Currency.uah:
        return 'UAH';
      case Currency.usd:
        return 'USD';
    }
  }

  String get symbol {
    switch (this) {
      case Currency.uah:
        return '₴';
      case Currency.usd:
        return '\$';
    }
  }

  String get name {
    switch (this) {
      case Currency.uah:
        return 'Ukrainian Hryvnia';
      case Currency.usd:
        return 'US Dollar';
    }
  }

  int get decimalPlaces {
    switch (this) {
      case Currency.uah:
        return 2;
      case Currency.usd:
        return 2;
    }
  }

  bool get symbolAtStart {
    switch (this) {
      case Currency.uah:
        return false;
      case Currency.usd:
        return true;
    }
  }
}