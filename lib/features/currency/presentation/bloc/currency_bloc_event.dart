import 'package:currency_service_demo/features/currency/domain/entities/currency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'currency_bloc_event.freezed.dart';

@freezed
class CurrencyBlocEvent with _$CurrencyBlocEvent {

  const factory CurrencyBlocEvent.init() = InitEvent;

  const factory CurrencyBlocEvent.setCurrency(Currency currency) =
      SetCurrencyEvent;

  const factory CurrencyBlocEvent.updateAmount(String amount) =
      UpdateAmountEvent;

  const factory CurrencyBlocEvent.multiplyAmount(double multiplier) =
      MultiplyAmountEvent;

  const factory CurrencyBlocEvent.divideAmount(double divisor) =
      DivideAmountEvent;

  const factory CurrencyBlocEvent.addAmount(double addValue) = AddAmountEvent;
}
