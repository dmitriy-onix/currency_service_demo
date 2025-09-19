// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'currency_bloc_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CurrencyBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyBlocEvent()';
}


}

/// @nodoc
class $CurrencyBlocEventCopyWith<$Res>  {
$CurrencyBlocEventCopyWith(CurrencyBlocEvent _, $Res Function(CurrencyBlocEvent) __);
}


/// Adds pattern-matching-related methods to [CurrencyBlocEvent].
extension CurrencyBlocEventPatterns on CurrencyBlocEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitEvent value)?  init,TResult Function( SetCurrencyEvent value)?  setCurrency,TResult Function( UpdateAmountEvent value)?  updateAmount,TResult Function( MultiplyAmountEvent value)?  multiplyAmount,TResult Function( DivideAmountEvent value)?  divideAmount,TResult Function( AddAmountEvent value)?  addAmount,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init(_that);case SetCurrencyEvent() when setCurrency != null:
return setCurrency(_that);case UpdateAmountEvent() when updateAmount != null:
return updateAmount(_that);case MultiplyAmountEvent() when multiplyAmount != null:
return multiplyAmount(_that);case DivideAmountEvent() when divideAmount != null:
return divideAmount(_that);case AddAmountEvent() when addAmount != null:
return addAmount(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitEvent value)  init,required TResult Function( SetCurrencyEvent value)  setCurrency,required TResult Function( UpdateAmountEvent value)  updateAmount,required TResult Function( MultiplyAmountEvent value)  multiplyAmount,required TResult Function( DivideAmountEvent value)  divideAmount,required TResult Function( AddAmountEvent value)  addAmount,}){
final _that = this;
switch (_that) {
case InitEvent():
return init(_that);case SetCurrencyEvent():
return setCurrency(_that);case UpdateAmountEvent():
return updateAmount(_that);case MultiplyAmountEvent():
return multiplyAmount(_that);case DivideAmountEvent():
return divideAmount(_that);case AddAmountEvent():
return addAmount(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitEvent value)?  init,TResult? Function( SetCurrencyEvent value)?  setCurrency,TResult? Function( UpdateAmountEvent value)?  updateAmount,TResult? Function( MultiplyAmountEvent value)?  multiplyAmount,TResult? Function( DivideAmountEvent value)?  divideAmount,TResult? Function( AddAmountEvent value)?  addAmount,}){
final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init(_that);case SetCurrencyEvent() when setCurrency != null:
return setCurrency(_that);case UpdateAmountEvent() when updateAmount != null:
return updateAmount(_that);case MultiplyAmountEvent() when multiplyAmount != null:
return multiplyAmount(_that);case DivideAmountEvent() when divideAmount != null:
return divideAmount(_that);case AddAmountEvent() when addAmount != null:
return addAmount(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( Currency currency)?  setCurrency,TResult Function( String amount)?  updateAmount,TResult Function( double multiplier)?  multiplyAmount,TResult Function( double divisor)?  divideAmount,TResult Function( double addValue)?  addAmount,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init();case SetCurrencyEvent() when setCurrency != null:
return setCurrency(_that.currency);case UpdateAmountEvent() when updateAmount != null:
return updateAmount(_that.amount);case MultiplyAmountEvent() when multiplyAmount != null:
return multiplyAmount(_that.multiplier);case DivideAmountEvent() when divideAmount != null:
return divideAmount(_that.divisor);case AddAmountEvent() when addAmount != null:
return addAmount(_that.addValue);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( Currency currency)  setCurrency,required TResult Function( String amount)  updateAmount,required TResult Function( double multiplier)  multiplyAmount,required TResult Function( double divisor)  divideAmount,required TResult Function( double addValue)  addAmount,}) {final _that = this;
switch (_that) {
case InitEvent():
return init();case SetCurrencyEvent():
return setCurrency(_that.currency);case UpdateAmountEvent():
return updateAmount(_that.amount);case MultiplyAmountEvent():
return multiplyAmount(_that.multiplier);case DivideAmountEvent():
return divideAmount(_that.divisor);case AddAmountEvent():
return addAmount(_that.addValue);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( Currency currency)?  setCurrency,TResult? Function( String amount)?  updateAmount,TResult? Function( double multiplier)?  multiplyAmount,TResult? Function( double divisor)?  divideAmount,TResult? Function( double addValue)?  addAmount,}) {final _that = this;
switch (_that) {
case InitEvent() when init != null:
return init();case SetCurrencyEvent() when setCurrency != null:
return setCurrency(_that.currency);case UpdateAmountEvent() when updateAmount != null:
return updateAmount(_that.amount);case MultiplyAmountEvent() when multiplyAmount != null:
return multiplyAmount(_that.multiplier);case DivideAmountEvent() when divideAmount != null:
return divideAmount(_that.divisor);case AddAmountEvent() when addAmount != null:
return addAmount(_that.addValue);case _:
  return null;

}
}

}

/// @nodoc


class InitEvent implements CurrencyBlocEvent {
  const InitEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyBlocEvent.init()';
}


}




/// @nodoc


class SetCurrencyEvent implements CurrencyBlocEvent {
  const SetCurrencyEvent(this.currency);
  

 final  Currency currency;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetCurrencyEventCopyWith<SetCurrencyEvent> get copyWith => _$SetCurrencyEventCopyWithImpl<SetCurrencyEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetCurrencyEvent&&(identical(other.currency, currency) || other.currency == currency));
}


@override
int get hashCode => Object.hash(runtimeType,currency);

@override
String toString() {
  return 'CurrencyBlocEvent.setCurrency(currency: $currency)';
}


}

/// @nodoc
abstract mixin class $SetCurrencyEventCopyWith<$Res> implements $CurrencyBlocEventCopyWith<$Res> {
  factory $SetCurrencyEventCopyWith(SetCurrencyEvent value, $Res Function(SetCurrencyEvent) _then) = _$SetCurrencyEventCopyWithImpl;
@useResult
$Res call({
 Currency currency
});




}
/// @nodoc
class _$SetCurrencyEventCopyWithImpl<$Res>
    implements $SetCurrencyEventCopyWith<$Res> {
  _$SetCurrencyEventCopyWithImpl(this._self, this._then);

  final SetCurrencyEvent _self;
  final $Res Function(SetCurrencyEvent) _then;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currency = null,}) {
  return _then(SetCurrencyEvent(
null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as Currency,
  ));
}


}

/// @nodoc


class UpdateAmountEvent implements CurrencyBlocEvent {
  const UpdateAmountEvent(this.amount);
  

 final  String amount;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateAmountEventCopyWith<UpdateAmountEvent> get copyWith => _$UpdateAmountEventCopyWithImpl<UpdateAmountEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateAmountEvent&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,amount);

@override
String toString() {
  return 'CurrencyBlocEvent.updateAmount(amount: $amount)';
}


}

/// @nodoc
abstract mixin class $UpdateAmountEventCopyWith<$Res> implements $CurrencyBlocEventCopyWith<$Res> {
  factory $UpdateAmountEventCopyWith(UpdateAmountEvent value, $Res Function(UpdateAmountEvent) _then) = _$UpdateAmountEventCopyWithImpl;
@useResult
$Res call({
 String amount
});




}
/// @nodoc
class _$UpdateAmountEventCopyWithImpl<$Res>
    implements $UpdateAmountEventCopyWith<$Res> {
  _$UpdateAmountEventCopyWithImpl(this._self, this._then);

  final UpdateAmountEvent _self;
  final $Res Function(UpdateAmountEvent) _then;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,}) {
  return _then(UpdateAmountEvent(
null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MultiplyAmountEvent implements CurrencyBlocEvent {
  const MultiplyAmountEvent(this.multiplier);
  

 final  double multiplier;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MultiplyAmountEventCopyWith<MultiplyAmountEvent> get copyWith => _$MultiplyAmountEventCopyWithImpl<MultiplyAmountEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MultiplyAmountEvent&&(identical(other.multiplier, multiplier) || other.multiplier == multiplier));
}


@override
int get hashCode => Object.hash(runtimeType,multiplier);

@override
String toString() {
  return 'CurrencyBlocEvent.multiplyAmount(multiplier: $multiplier)';
}


}

/// @nodoc
abstract mixin class $MultiplyAmountEventCopyWith<$Res> implements $CurrencyBlocEventCopyWith<$Res> {
  factory $MultiplyAmountEventCopyWith(MultiplyAmountEvent value, $Res Function(MultiplyAmountEvent) _then) = _$MultiplyAmountEventCopyWithImpl;
@useResult
$Res call({
 double multiplier
});




}
/// @nodoc
class _$MultiplyAmountEventCopyWithImpl<$Res>
    implements $MultiplyAmountEventCopyWith<$Res> {
  _$MultiplyAmountEventCopyWithImpl(this._self, this._then);

  final MultiplyAmountEvent _self;
  final $Res Function(MultiplyAmountEvent) _then;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? multiplier = null,}) {
  return _then(MultiplyAmountEvent(
null == multiplier ? _self.multiplier : multiplier // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class DivideAmountEvent implements CurrencyBlocEvent {
  const DivideAmountEvent(this.divisor);
  

 final  double divisor;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DivideAmountEventCopyWith<DivideAmountEvent> get copyWith => _$DivideAmountEventCopyWithImpl<DivideAmountEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DivideAmountEvent&&(identical(other.divisor, divisor) || other.divisor == divisor));
}


@override
int get hashCode => Object.hash(runtimeType,divisor);

@override
String toString() {
  return 'CurrencyBlocEvent.divideAmount(divisor: $divisor)';
}


}

/// @nodoc
abstract mixin class $DivideAmountEventCopyWith<$Res> implements $CurrencyBlocEventCopyWith<$Res> {
  factory $DivideAmountEventCopyWith(DivideAmountEvent value, $Res Function(DivideAmountEvent) _then) = _$DivideAmountEventCopyWithImpl;
@useResult
$Res call({
 double divisor
});




}
/// @nodoc
class _$DivideAmountEventCopyWithImpl<$Res>
    implements $DivideAmountEventCopyWith<$Res> {
  _$DivideAmountEventCopyWithImpl(this._self, this._then);

  final DivideAmountEvent _self;
  final $Res Function(DivideAmountEvent) _then;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? divisor = null,}) {
  return _then(DivideAmountEvent(
null == divisor ? _self.divisor : divisor // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class AddAmountEvent implements CurrencyBlocEvent {
  const AddAmountEvent(this.addValue);
  

 final  double addValue;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddAmountEventCopyWith<AddAmountEvent> get copyWith => _$AddAmountEventCopyWithImpl<AddAmountEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddAmountEvent&&(identical(other.addValue, addValue) || other.addValue == addValue));
}


@override
int get hashCode => Object.hash(runtimeType,addValue);

@override
String toString() {
  return 'CurrencyBlocEvent.addAmount(addValue: $addValue)';
}


}

/// @nodoc
abstract mixin class $AddAmountEventCopyWith<$Res> implements $CurrencyBlocEventCopyWith<$Res> {
  factory $AddAmountEventCopyWith(AddAmountEvent value, $Res Function(AddAmountEvent) _then) = _$AddAmountEventCopyWithImpl;
@useResult
$Res call({
 double addValue
});




}
/// @nodoc
class _$AddAmountEventCopyWithImpl<$Res>
    implements $AddAmountEventCopyWith<$Res> {
  _$AddAmountEventCopyWithImpl(this._self, this._then);

  final AddAmountEvent _self;
  final $Res Function(AddAmountEvent) _then;

/// Create a copy of CurrencyBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? addValue = null,}) {
  return _then(AddAmountEvent(
null == addValue ? _self.addValue : addValue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
