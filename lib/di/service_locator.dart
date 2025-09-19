import 'package:currency_service_demo/di/registrations/local_registration.dart';
import 'package:currency_service_demo/di/registrations/repositories_registration.dart';
import 'package:currency_service_demo/di/registrations/use_cases_registration.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> initializeDi() async {
  registerLocal(getIt);
  registerRepositories(getIt);
  registerUseCases(getIt);
}
