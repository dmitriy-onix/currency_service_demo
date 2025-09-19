import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:currency_service_demo/arch/bloc/base_bloc/base_bloc.dart';
import 'package:currency_service_demo/features/currency/domain/entities/currency_amount.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/get_current_currency.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/set_currency.dart';
import 'package:currency_service_demo/features/currency/domain/usecases/watch_currency.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_event.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_sr.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_bloc_state.dart';
import 'package:currency_service_demo/features/currency/presentation/bloc/currency_operation_failure.dart';

class CurrencyBloc
    extends BaseBloc<CurrencyBlocEvent, CurrencyBlocState, CurrencyBlocSR> {
  final GetCurrentCurrency _getCurrentCurrency;
  final SetCurrency _setCurrency;
  final WatchCurrency _watchCurrency;

  late StreamSubscription _currencySubscription;

  CurrencyBloc(this._getCurrentCurrency, this._setCurrency, this._watchCurrency)
    : super(CurrencyBlocState(amount: CurrencyAmount.empty())) {
    on<InitEvent>(_onInit);
    on<SetCurrencyEvent>(_onSetCurrency);
    on<UpdateAmountEvent>(_onUpdateAmount);
    on<MultiplyAmountEvent>(_onMultiplyAmount);
    on<DivideAmountEvent>(_onDivideAmount);
    on<AddAmountEvent>(_onAddAmount);

    _initializeCurrency();
  }

  FutureOr<void> _onInit(InitEvent event, Emitter<CurrencyBlocState> emit) {
    try {
      final currentCurrency = _getCurrentCurrency();
      final newAmount = CurrencyAmount(
        value: 101.53,
        currency: currentCurrency,
      );
      emit(state.copyWith(amount: newAmount));
      addSr(CurrencyBlocSR.initFields(newAmount.rawStringValue));
    } catch (e) {
      onFailure(CurrencyOperationFailure());
    }
  }

  void _initializeCurrency() {
    _currencySubscription = _watchCurrency().listen((currency) {
      if (!isClosed) {
        add(CurrencyBlocEvent.setCurrency(currency));
      }
    });
  }

  Future<void> _onSetCurrency(
    SetCurrencyEvent event,
    Emitter<CurrencyBlocState> emit,
  ) async {
    try {
      final newAmount = state.amount.copyWith(currency: event.currency);
      emit(state.copyWith(amount: newAmount));
      await _setCurrency(event.currency);
    } catch (e) {
      onFailure(CurrencyOperationFailure());
    }
  }

  void _onUpdateAmount(
    UpdateAmountEvent event,
    Emitter<CurrencyBlocState> emit,
  ) {
    try {
      final newAmount = CurrencyAmount.fromString(
        value: event.amount,
        currency: state.amount.currency,
      );
      emit(state.copyWith(amount: newAmount));
    } catch (e) {
      // Keep current state if parsing fails
    }
  }

  void _onMultiplyAmount(
    MultiplyAmountEvent event,
    Emitter<CurrencyBlocState> emit,
  ) {
    try {
      final result = state.amount * event.multiplier;
      addSr(
        CurrencyBlocSR.showOperationResult(
          result: result,
          operation: 'Multiply by ${event.multiplier}',
        ),
      );
    } catch (e) {
      onFailure(CurrencyOperationFailure());
    }
  }

  void _onDivideAmount(
    DivideAmountEvent event,
    Emitter<CurrencyBlocState> emit,
  ) {
    try {
      final result = state.amount / event.divisor;
      addSr(
        CurrencyBlocSR.showOperationResult(
          result: result,
          operation: 'Divide by ${event.divisor}',
        ),
      );
    } catch (e) {
      onFailure(CurrencyOperationFailure());
    }
  }

  void _onAddAmount(AddAmountEvent event, Emitter<CurrencyBlocState> emit) {
    try {
      final addAmount = CurrencyAmount(
        value: event.addValue,
        currency: state.amount.currency,
      );
      final result = state.amount + addAmount;
      addSr(
        CurrencyBlocSR.showOperationResult(
          result: result,
          operation: 'Add ${event.addValue}',
        ),
      );
    } catch (e) {
      onFailure(CurrencyOperationFailure());
    }
  }

  @override
  Future<void> close() {
    _currencySubscription.cancel();
    return super.close();
  }
}
