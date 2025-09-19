// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'currency_bloc_sr.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CurrencyBlocSR {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyBlocSR);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyBlocSR()';
}


}

/// @nodoc
class $CurrencyBlocSRCopyWith<$Res>  {
$CurrencyBlocSRCopyWith(CurrencyBlocSR _, $Res Function(CurrencyBlocSR) __);
}


/// Adds pattern-matching-related methods to [CurrencyBlocSR].
extension CurrencyBlocSRPatterns on CurrencyBlocSR {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ShowOperationResult value)?  showOperationResult,TResult Function( _InitFieldsSR value)?  initFields,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShowOperationResult() when showOperationResult != null:
return showOperationResult(_that);case _InitFieldsSR() when initFields != null:
return initFields(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ShowOperationResult value)  showOperationResult,required TResult Function( _InitFieldsSR value)  initFields,}){
final _that = this;
switch (_that) {
case _ShowOperationResult():
return showOperationResult(_that);case _InitFieldsSR():
return initFields(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ShowOperationResult value)?  showOperationResult,TResult? Function( _InitFieldsSR value)?  initFields,}){
final _that = this;
switch (_that) {
case _ShowOperationResult() when showOperationResult != null:
return showOperationResult(_that);case _InitFieldsSR() when initFields != null:
return initFields(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CurrencyAmount result,  String operation)?  showOperationResult,TResult Function( String value)?  initFields,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShowOperationResult() when showOperationResult != null:
return showOperationResult(_that.result,_that.operation);case _InitFieldsSR() when initFields != null:
return initFields(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CurrencyAmount result,  String operation)  showOperationResult,required TResult Function( String value)  initFields,}) {final _that = this;
switch (_that) {
case _ShowOperationResult():
return showOperationResult(_that.result,_that.operation);case _InitFieldsSR():
return initFields(_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CurrencyAmount result,  String operation)?  showOperationResult,TResult? Function( String value)?  initFields,}) {final _that = this;
switch (_that) {
case _ShowOperationResult() when showOperationResult != null:
return showOperationResult(_that.result,_that.operation);case _InitFieldsSR() when initFields != null:
return initFields(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _ShowOperationResult implements CurrencyBlocSR {
  const _ShowOperationResult({required this.result, required this.operation});
  

 final  CurrencyAmount result;
 final  String operation;

/// Create a copy of CurrencyBlocSR
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShowOperationResultCopyWith<_ShowOperationResult> get copyWith => __$ShowOperationResultCopyWithImpl<_ShowOperationResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowOperationResult&&(identical(other.result, result) || other.result == result)&&(identical(other.operation, operation) || other.operation == operation));
}


@override
int get hashCode => Object.hash(runtimeType,result,operation);

@override
String toString() {
  return 'CurrencyBlocSR.showOperationResult(result: $result, operation: $operation)';
}


}

/// @nodoc
abstract mixin class _$ShowOperationResultCopyWith<$Res> implements $CurrencyBlocSRCopyWith<$Res> {
  factory _$ShowOperationResultCopyWith(_ShowOperationResult value, $Res Function(_ShowOperationResult) _then) = __$ShowOperationResultCopyWithImpl;
@useResult
$Res call({
 CurrencyAmount result, String operation
});




}
/// @nodoc
class __$ShowOperationResultCopyWithImpl<$Res>
    implements _$ShowOperationResultCopyWith<$Res> {
  __$ShowOperationResultCopyWithImpl(this._self, this._then);

  final _ShowOperationResult _self;
  final $Res Function(_ShowOperationResult) _then;

/// Create a copy of CurrencyBlocSR
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? result = null,Object? operation = null,}) {
  return _then(_ShowOperationResult(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as CurrencyAmount,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _InitFieldsSR implements CurrencyBlocSR {
  const _InitFieldsSR(this.value);
  

 final  String value;

/// Create a copy of CurrencyBlocSR
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitFieldsSRCopyWith<_InitFieldsSR> get copyWith => __$InitFieldsSRCopyWithImpl<_InitFieldsSR>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitFieldsSR&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'CurrencyBlocSR.initFields(value: $value)';
}


}

/// @nodoc
abstract mixin class _$InitFieldsSRCopyWith<$Res> implements $CurrencyBlocSRCopyWith<$Res> {
  factory _$InitFieldsSRCopyWith(_InitFieldsSR value, $Res Function(_InitFieldsSR) _then) = __$InitFieldsSRCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class __$InitFieldsSRCopyWithImpl<$Res>
    implements _$InitFieldsSRCopyWith<$Res> {
  __$InitFieldsSRCopyWithImpl(this._self, this._then);

  final _InitFieldsSR _self;
  final $Res Function(_InitFieldsSR) _then;

/// Create a copy of CurrencyBlocSR
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_InitFieldsSR(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
