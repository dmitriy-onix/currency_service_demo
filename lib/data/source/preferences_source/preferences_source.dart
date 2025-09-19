abstract class PreferencesSource {
  Future<void> setCurrency(String value);

  Future<String?> getCurrency();
}
