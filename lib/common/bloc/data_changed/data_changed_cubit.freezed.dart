// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data_changed_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DataChangedState {

 int get version;
/// Create a copy of DataChangedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataChangedStateCopyWith<DataChangedState> get copyWith => _$DataChangedStateCopyWithImpl<DataChangedState>(this as DataChangedState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DataChangedState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataChangedState&&(identical(other.version, _this.version) || other.version == _this.version));
}


@override
int get hashCode {
  final _this = this as DataChangedState;
  return Object.hash(runtimeType,_this.version);
}

@override
String toString() {
  final _this = this as DataChangedState;
  return 'DataChangedState(version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $DataChangedStateCopyWith<$Res>  {
  factory $DataChangedStateCopyWith(DataChangedState value, $Res Function(DataChangedState) _then) = _$DataChangedStateCopyWithImpl;
@useResult
$Res call({
 int version
});




}
/// @nodoc
class _$DataChangedStateCopyWithImpl<$Res>
    implements $DataChangedStateCopyWith<$Res> {
  _$DataChangedStateCopyWithImpl(this._self, this._then);

  final DataChangedState _self;
  final $Res Function(DataChangedState) _then;

/// Create a copy of DataChangedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,}) {
  return _then(DataChangedState(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DataChangedState].
extension DataChangedStatePatterns on DataChangedState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DataChangedState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DataChangedState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DataChangedState value)  $default,){
final _that = this;
switch (_that) {
case _DataChangedState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DataChangedState value)?  $default,){
final _that = this;
switch (_that) {
case _DataChangedState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DataChangedState() when $default != null:
return $default(_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version)  $default,) {final _that = this;
switch (_that) {
case _DataChangedState():
return $default(_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version)?  $default,) {final _that = this;
switch (_that) {
case _DataChangedState() when $default != null:
return $default(_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _DataChangedState implements DataChangedState {
  const _DataChangedState({this.version = 0});
  

@override@JsonKey() final  int version;

/// Create a copy of DataChangedState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DataChangedStateCopyWith<_DataChangedState> get copyWith => __$DataChangedStateCopyWithImpl<_DataChangedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DataChangedState&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,version);
}

@override
String toString() {
    return 'DataChangedState(version: $version)';
}


}

/// @nodoc
abstract mixin class _$DataChangedStateCopyWith<$Res> implements $DataChangedStateCopyWith<$Res> {
  factory _$DataChangedStateCopyWith(_DataChangedState value, $Res Function(_DataChangedState) _then) = __$DataChangedStateCopyWithImpl;
@override @useResult
$Res call({
 int version
});




}
/// @nodoc
class __$DataChangedStateCopyWithImpl<$Res>
    implements _$DataChangedStateCopyWith<$Res> {
  __$DataChangedStateCopyWithImpl(this._self, this._then);

  final _DataChangedState _self;
  final $Res Function(_DataChangedState) _then;

/// Create a copy of DataChangedState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,}) {
  return _then(_DataChangedState(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
