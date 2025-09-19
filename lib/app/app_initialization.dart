import 'package:currency_service_demo/di/service_locator.dart';
import 'package:currency_service_demo/features/currency/domain/repositories/currency_repository.dart';
import 'package:get_it/get_it.dart';

class Initialization {
  static final Initialization _instance = Initialization._privateConstructor();

  static Initialization get I => _instance;

  Initialization._privateConstructor();

  Future<void> initApp() async {
    await initializeDi();

    await GetIt.I.get<CurrencyRepository>().init();
  }
}
