// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'currency_bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CurrencyBlocState {

 CurrencyAmount get amount;
/// Create a copy of CurrencyBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrencyBlocStateCopyWith<CurrencyBlocState> get copyWith => _$CurrencyBlocStateCopyWithImpl<CurrencyBlocState>(this as CurrencyBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyBlocState&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,amount);

@override
String toString() {
  return 'CurrencyBlocState(amount: $amount)';
}


}

/// @nodoc
abstract mixin class $CurrencyBlocStateCopyWith<$Res>  {
  factory $CurrencyBlocStateCopyWith(CurrencyBlocState value, $Res Function(CurrencyBlocState) _then) = _$CurrencyBlocStateCopyWithImpl;
@useResult
$Res call({
 CurrencyAmount amount
});




}
/// @nodoc
class _$CurrencyBlocStateCopyWithImpl<$Res>
    implements $CurrencyBlocStateCopyWith<$Res> {
  _$CurrencyBlocStateCopyWithImpl(this._self, this._then);

  final CurrencyBlocState _self;
  final $Res Function(CurrencyBlocState) _then;

/// Create a copy of CurrencyBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,}) {
  return _then(_self.copyWith(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as CurrencyAmount,
  ));
}

}


/// Adds pattern-matching-related methods to [CurrencyBlocState].
extension CurrencyBlocStatePatterns on CurrencyBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CurrencyBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CurrencyBlocState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CurrencyBlocState value)  $default,){
final _that = this;
switch (_that) {
case _CurrencyBlocState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CurrencyBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _CurrencyBlocState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CurrencyAmount amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CurrencyBlocState() when $default != null:
return $default(_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CurrencyAmount amount)  $default,) {final _that = this;
switch (_that) {
case _CurrencyBlocState():
return $default(_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CurrencyAmount amount)?  $default,) {final _that = this;
switch (_that) {
case _CurrencyBlocState() when $default != null:
return $default(_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class _CurrencyBlocState implements CurrencyBlocState {
  const _CurrencyBlocState({required this.amount});
  

@override final  CurrencyAmount amount;

/// Create a copy of CurrencyBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrencyBlocStateCopyWith<_CurrencyBlocState> get copyWith => __$CurrencyBlocStateCopyWithImpl<_CurrencyBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrencyBlocState&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,amount);

@override
String toString() {
  return 'CurrencyBlocState(amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$CurrencyBlocStateCopyWith<$Res> implements $CurrencyBlocStateCopyWith<$Res> {
  factory _$CurrencyBlocStateCopyWith(_CurrencyBlocState value, $Res Function(_CurrencyBlocState) _then) = __$CurrencyBlocStateCopyWithImpl;
@override @useResult
$Res call({
 CurrencyAmount amount
});




}
/// @nodoc
class __$CurrencyBlocStateCopyWithImpl<$Res>
    implements _$CurrencyBlocStateCopyWith<$Res> {
  __$CurrencyBlocStateCopyWithImpl(this._self, this._then);

  final _CurrencyBlocState _self;
  final $Res Function(_CurrencyBlocState) _then;

/// Create a copy of CurrencyBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,}) {
  return _then(_CurrencyBlocState(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as CurrencyAmount,
  ));
}


}

// dart format on
