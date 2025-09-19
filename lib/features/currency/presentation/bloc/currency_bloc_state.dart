import 'package:currency_service_demo/features/currency/domain/entities/currency_amount.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'currency_bloc_state.freezed.dart';

@freezed
abstract class CurrencyBlocState with _$CurrencyBlocState {
  const factory CurrencyBlocState({
    required CurrencyAmount amount,
  }) = _CurrencyBlocState;
}