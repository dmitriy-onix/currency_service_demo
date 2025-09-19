import 'package:currency_service_demo/features/currency/domain/entities/currency_amount.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'currency_bloc_sr.freezed.dart';

@freezed
abstract class CurrencyBlocSR with _$CurrencyBlocSR {
  const factory CurrencyBlocSR.showOperationResult({
    required CurrencyAmount result,
    required String operation,
  }) = _ShowOperationResult;

  const factory CurrencyBlocSR.initFields(String value) = _InitFieldsSR;
}
