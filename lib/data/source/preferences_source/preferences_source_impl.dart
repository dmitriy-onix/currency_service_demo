import 'package:currency_service_demo/arch/data/local/prefs/shared_preferences_storage.dart';
import 'package:currency_service_demo/data/source/preferences_source/preferences_keys.dart';
import 'package:currency_service_demo/data/source/preferences_source/preferences_source.dart';

class PreferencesSourceImpl implements PreferencesSource {
  final SharedPreferencesStorage _preferences;

  PreferencesSourceImpl(this._preferences);

  @override
  Future<String?> getCurrency() {
    return _preferences.get<String>(PrefsKeys.selectedCurrency, '');
  }

  @override
  Future<void> setCurrency(String value) async {
    await _preferences.put<String>(PrefsKeys.selectedCurrency, value);
  }
}
