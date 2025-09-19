import 'package:currency_service_demo/features/currency/domain/repositories/currency_repository.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/get_current_currency.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/set_currency.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/watch_currency.dart';
import 'package:get_it/get_it.dart';

void registerUseCases(GetIt getIt) {
  getIt
    ..registerLazySingleton<GetCurrentCurrency>(
      () => GetCurrentCurrency(getIt.get<CurrencyRepository>()),
    )
    ..registerLazySingleton<SetCurrency>(
      () => SetCurrency(getIt.get<CurrencyRepository>()),
    )
    ..registerLazySingleton<WatchCurrency>(
      () => WatchCurrency(getIt.get<CurrencyRepository>()),
    );
}
