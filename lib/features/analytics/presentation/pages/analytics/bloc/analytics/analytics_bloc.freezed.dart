// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnalyticsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalyticsEvent()';
}


}

/// @nodoc
class $AnalyticsEventCopyWith<$Res>  {
$AnalyticsEventCopyWith(AnalyticsEvent _, $Res Function(AnalyticsEvent) __);
}


/// Adds pattern-matching-related methods to [AnalyticsEvent].
extension AnalyticsEventPatterns on AnalyticsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedAnalyticsEvent value)?  started,TResult Function( RefreshAnalyticsEvent value)?  refresh,TResult Function( TypeChangedAnalyticsEvent value)?  typeChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedAnalyticsEvent() when started != null:
return started(_that);case RefreshAnalyticsEvent() when refresh != null:
return refresh(_that);case TypeChangedAnalyticsEvent() when typeChanged != null:
return typeChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedAnalyticsEvent value)  started,required TResult Function( RefreshAnalyticsEvent value)  refresh,required TResult Function( TypeChangedAnalyticsEvent value)  typeChanged,}){
final _that = this;
switch (_that) {
case StartedAnalyticsEvent():
return started(_that);case RefreshAnalyticsEvent():
return refresh(_that);case TypeChangedAnalyticsEvent():
return typeChanged(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedAnalyticsEvent value)?  started,TResult? Function( RefreshAnalyticsEvent value)?  refresh,TResult? Function( TypeChangedAnalyticsEvent value)?  typeChanged,}){
final _that = this;
switch (_that) {
case StartedAnalyticsEvent() when started != null:
return started(_that);case RefreshAnalyticsEvent() when refresh != null:
return refresh(_that);case TypeChangedAnalyticsEvent() when typeChanged != null:
return typeChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refresh,TResult Function( TransactionType type)?  typeChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedAnalyticsEvent() when started != null:
return started();case RefreshAnalyticsEvent() when refresh != null:
return refresh();case TypeChangedAnalyticsEvent() when typeChanged != null:
return typeChanged(_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refresh,required TResult Function( TransactionType type)  typeChanged,}) {final _that = this;
switch (_that) {
case StartedAnalyticsEvent():
return started();case RefreshAnalyticsEvent():
return refresh();case TypeChangedAnalyticsEvent():
return typeChanged(_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refresh,TResult? Function( TransactionType type)?  typeChanged,}) {final _that = this;
switch (_that) {
case StartedAnalyticsEvent() when started != null:
return started();case RefreshAnalyticsEvent() when refresh != null:
return refresh();case TypeChangedAnalyticsEvent() when typeChanged != null:
return typeChanged(_that.type);case _:
  return null;

}
}

}

/// @nodoc


class StartedAnalyticsEvent implements AnalyticsEvent {
  const StartedAnalyticsEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedAnalyticsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalyticsEvent.started()';
}


}




/// @nodoc


class RefreshAnalyticsEvent implements AnalyticsEvent {
  const RefreshAnalyticsEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshAnalyticsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalyticsEvent.refresh()';
}


}




/// @nodoc


class TypeChangedAnalyticsEvent implements AnalyticsEvent {
  const TypeChangedAnalyticsEvent(this.type);
  

 final  TransactionType type;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypeChangedAnalyticsEventCopyWith<TypeChangedAnalyticsEvent> get copyWith => _$TypeChangedAnalyticsEventCopyWithImpl<TypeChangedAnalyticsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TypeChangedAnalyticsEvent&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type);
}

@override
String toString() {
    return 'AnalyticsEvent.typeChanged(type: $type)';
}


}

/// @nodoc
abstract mixin class $TypeChangedAnalyticsEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $TypeChangedAnalyticsEventCopyWith(TypeChangedAnalyticsEvent value, $Res Function(TypeChangedAnalyticsEvent) _then) = _$TypeChangedAnalyticsEventCopyWithImpl;
@useResult
$Res call({
 TransactionType type
});




}
/// @nodoc
class _$TypeChangedAnalyticsEventCopyWithImpl<$Res>
    implements $TypeChangedAnalyticsEventCopyWith<$Res> {
  _$TypeChangedAnalyticsEventCopyWithImpl(this._self, this._then);

  final TypeChangedAnalyticsEvent _self;
  final $Res Function(TypeChangedAnalyticsEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(TypeChangedAnalyticsEvent(
null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,
  ));
}


}

/// @nodoc
mixin _$AnalyticsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalyticsState()';
}


}

/// @nodoc
class $AnalyticsStateCopyWith<$Res>  {
$AnalyticsStateCopyWith(AnalyticsState _, $Res Function(AnalyticsState) __);
}


/// Adds pattern-matching-related methods to [AnalyticsState].
extension AnalyticsStatePatterns on AnalyticsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AnalyticsInitial value)?  initial,TResult Function( AnalyticsLoading value)?  loading,TResult Function( AnalyticsError value)?  error,TResult Function( AnalyticsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AnalyticsInitial() when initial != null:
return initial(_that);case AnalyticsLoading() when loading != null:
return loading(_that);case AnalyticsError() when error != null:
return error(_that);case AnalyticsLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AnalyticsInitial value)  initial,required TResult Function( AnalyticsLoading value)  loading,required TResult Function( AnalyticsError value)  error,required TResult Function( AnalyticsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case AnalyticsInitial():
return initial(_that);case AnalyticsLoading():
return loading(_that);case AnalyticsError():
return error(_that);case AnalyticsLoaded():
return loaded(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AnalyticsInitial value)?  initial,TResult? Function( AnalyticsLoading value)?  loading,TResult? Function( AnalyticsError value)?  error,TResult? Function( AnalyticsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case AnalyticsInitial() when initial != null:
return initial(_that);case AnalyticsLoading() when loading != null:
return loading(_that);case AnalyticsError() when error != null:
return error(_that);case AnalyticsLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( AppException failure)?  error,TResult Function( AnalyticsSummaryEntity summary,  TransactionType selectedType)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AnalyticsInitial() when initial != null:
return initial();case AnalyticsLoading() when loading != null:
return loading();case AnalyticsError() when error != null:
return error(_that.failure);case AnalyticsLoaded() when loaded != null:
return loaded(_that.summary,_that.selectedType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( AppException failure)  error,required TResult Function( AnalyticsSummaryEntity summary,  TransactionType selectedType)  loaded,}) {final _that = this;
switch (_that) {
case AnalyticsInitial():
return initial();case AnalyticsLoading():
return loading();case AnalyticsError():
return error(_that.failure);case AnalyticsLoaded():
return loaded(_that.summary,_that.selectedType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( AppException failure)?  error,TResult? Function( AnalyticsSummaryEntity summary,  TransactionType selectedType)?  loaded,}) {final _that = this;
switch (_that) {
case AnalyticsInitial() when initial != null:
return initial();case AnalyticsLoading() when loading != null:
return loading();case AnalyticsError() when error != null:
return error(_that.failure);case AnalyticsLoaded() when loaded != null:
return loaded(_that.summary,_that.selectedType);case _:
  return null;

}
}

}

/// @nodoc


class AnalyticsInitial implements AnalyticsState {
  const AnalyticsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalyticsState.initial()';
}


}




/// @nodoc


class AnalyticsLoading implements AnalyticsState {
  const AnalyticsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AnalyticsState.loading()';
}


}




/// @nodoc


class AnalyticsError implements AnalyticsState {
  const AnalyticsError({required this.failure});
  

 final  AppException failure;

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalyticsErrorCopyWith<AnalyticsError> get copyWith => _$AnalyticsErrorCopyWithImpl<AnalyticsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AnalyticsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AnalyticsErrorCopyWith<$Res> implements $AnalyticsStateCopyWith<$Res> {
  factory $AnalyticsErrorCopyWith(AnalyticsError value, $Res Function(AnalyticsError) _then) = _$AnalyticsErrorCopyWithImpl;
@useResult
$Res call({
 AppException failure
});




}
/// @nodoc
class _$AnalyticsErrorCopyWithImpl<$Res>
    implements $AnalyticsErrorCopyWith<$Res> {
  _$AnalyticsErrorCopyWithImpl(this._self, this._then);

  final AnalyticsError _self;
  final $Res Function(AnalyticsError) _then;

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AnalyticsError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppException,
  ));
}


}

/// @nodoc


class AnalyticsLoaded implements AnalyticsState {
  const AnalyticsLoaded({required this.summary, required this.selectedType});
  

 final  AnalyticsSummaryEntity summary;
 final  TransactionType selectedType;

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalyticsLoadedCopyWith<AnalyticsLoaded> get copyWith => _$AnalyticsLoadedCopyWithImpl<AnalyticsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsLoaded&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.selectedType, selectedType) || other.selectedType == selectedType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,selectedType);
}

@override
String toString() {
    return 'AnalyticsState.loaded(summary: $summary, selectedType: $selectedType)';
}


}

/// @nodoc
abstract mixin class $AnalyticsLoadedCopyWith<$Res> implements $AnalyticsStateCopyWith<$Res> {
  factory $AnalyticsLoadedCopyWith(AnalyticsLoaded value, $Res Function(AnalyticsLoaded) _then) = _$AnalyticsLoadedCopyWithImpl;
@useResult
$Res call({
 AnalyticsSummaryEntity summary, TransactionType selectedType
});




}
/// @nodoc
class _$AnalyticsLoadedCopyWithImpl<$Res>
    implements $AnalyticsLoadedCopyWith<$Res> {
  _$AnalyticsLoadedCopyWithImpl(this._self, this._then);

  final AnalyticsLoaded _self;
  final $Res Function(AnalyticsLoaded) _then;

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? selectedType = null,}) {
  return _then(AnalyticsLoaded(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as AnalyticsSummaryEntity,selectedType: null == selectedType ? _self.selectedType : selectedType // ignore: cast_nullable_to_non_nullable
as TransactionType,
  ));
}


}

// dart format on
