import 'package:currency_service_demo/features/currency/data/datasources/currency_local_data_source.dart';
import 'package:currency_service_demo/features/currency/data/repositories/currency_repository_impl.dart';
import 'package:currency_service_demo/features/currency/domain/repositories/currency_repository.dart';
import 'package:get_it/get_it.dart';

void registerRepositories(GetIt getIt) {
  getIt.registerSingleton<CurrencyRepository>(
    CurrencyRepositoryImpl(getIt.get<CurrencyLocalDataSource>()),
  );
}
