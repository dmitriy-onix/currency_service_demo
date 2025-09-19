import 'package:currency_service_demo/arch/data/local/prefs/shared_preferences_storage.dart';
import 'package:currency_service_demo/data/source/preferences_source/preferences_source.dart';
import 'package:currency_service_demo/data/source/preferences_source/preferences_source_impl.dart';
import 'package:currency_service_demo/features/currency/data/datasources/currency_local_data_source.dart';
import 'package:currency_service_demo/features/currency/data/datasources/currency_local_data_source_impl.dart';
import 'package:get_it/get_it.dart';

void registerLocal(GetIt getIt) {
  getIt
    ..registerLazySingleton(SharedPreferencesStorage.new)
    ..registerSingleton<PreferencesSource>(
      PreferencesSourceImpl(getIt.get<SharedPreferencesStorage>()),
    )
    ..registerSingleton<CurrencyLocalDataSource>(
      CurrencyLocalDataSourceImpl(getIt.get<PreferencesSource>()),
    );
}
