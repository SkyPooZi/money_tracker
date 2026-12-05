// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detail_transaction_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DetailTransactionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTransactionEvent()';
}


}

/// @nodoc
class $DetailTransactionEventCopyWith<$Res>  {
$DetailTransactionEventCopyWith(DetailTransactionEvent _, $Res Function(DetailTransactionEvent) __);
}


/// Adds pattern-matching-related methods to [DetailTransactionEvent].
extension DetailTransactionEventPatterns on DetailTransactionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedDetailTransactionEvent value)?  started,TResult Function( RefreshDetailTransactionEvent value)?  refresh,TResult Function( DeleteDetailTransactionEvent value)?  delete,TResult Function( ResetDetailTransactionEvent value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedDetailTransactionEvent() when started != null:
return started(_that);case RefreshDetailTransactionEvent() when refresh != null:
return refresh(_that);case DeleteDetailTransactionEvent() when delete != null:
return delete(_that);case ResetDetailTransactionEvent() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedDetailTransactionEvent value)  started,required TResult Function( RefreshDetailTransactionEvent value)  refresh,required TResult Function( DeleteDetailTransactionEvent value)  delete,required TResult Function( ResetDetailTransactionEvent value)  reset,}){
final _that = this;
switch (_that) {
case StartedDetailTransactionEvent():
return started(_that);case RefreshDetailTransactionEvent():
return refresh(_that);case DeleteDetailTransactionEvent():
return delete(_that);case ResetDetailTransactionEvent():
return reset(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedDetailTransactionEvent value)?  started,TResult? Function( RefreshDetailTransactionEvent value)?  refresh,TResult? Function( DeleteDetailTransactionEvent value)?  delete,TResult? Function( ResetDetailTransactionEvent value)?  reset,}){
final _that = this;
switch (_that) {
case StartedDetailTransactionEvent() when started != null:
return started(_that);case RefreshDetailTransactionEvent() when refresh != null:
return refresh(_that);case DeleteDetailTransactionEvent() when delete != null:
return delete(_that);case ResetDetailTransactionEvent() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  started,TResult Function( int id)?  refresh,TResult Function( int id)?  delete,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedDetailTransactionEvent() when started != null:
return started(_that.id);case RefreshDetailTransactionEvent() when refresh != null:
return refresh(_that.id);case DeleteDetailTransactionEvent() when delete != null:
return delete(_that.id);case ResetDetailTransactionEvent() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  started,required TResult Function( int id)  refresh,required TResult Function( int id)  delete,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case StartedDetailTransactionEvent():
return started(_that.id);case RefreshDetailTransactionEvent():
return refresh(_that.id);case DeleteDetailTransactionEvent():
return delete(_that.id);case ResetDetailTransactionEvent():
return reset();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  started,TResult? Function( int id)?  refresh,TResult? Function( int id)?  delete,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case StartedDetailTransactionEvent() when started != null:
return started(_that.id);case RefreshDetailTransactionEvent() when refresh != null:
return refresh(_that.id);case DeleteDetailTransactionEvent() when delete != null:
return delete(_that.id);case ResetDetailTransactionEvent() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class StartedDetailTransactionEvent implements DetailTransactionEvent {
  const StartedDetailTransactionEvent(this.id);
  

 final  int id;

/// Create a copy of DetailTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartedDetailTransactionEventCopyWith<StartedDetailTransactionEvent> get copyWith => _$StartedDetailTransactionEventCopyWithImpl<StartedDetailTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedDetailTransactionEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DetailTransactionEvent.started(id: $id)';
}


}

/// @nodoc
abstract mixin class $StartedDetailTransactionEventCopyWith<$Res> implements $DetailTransactionEventCopyWith<$Res> {
  factory $StartedDetailTransactionEventCopyWith(StartedDetailTransactionEvent value, $Res Function(StartedDetailTransactionEvent) _then) = _$StartedDetailTransactionEventCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$StartedDetailTransactionEventCopyWithImpl<$Res>
    implements $StartedDetailTransactionEventCopyWith<$Res> {
  _$StartedDetailTransactionEventCopyWithImpl(this._self, this._then);

  final StartedDetailTransactionEvent _self;
  final $Res Function(StartedDetailTransactionEvent) _then;

/// Create a copy of DetailTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(StartedDetailTransactionEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class RefreshDetailTransactionEvent implements DetailTransactionEvent {
  const RefreshDetailTransactionEvent(this.id);
  

 final  int id;

/// Create a copy of DetailTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshDetailTransactionEventCopyWith<RefreshDetailTransactionEvent> get copyWith => _$RefreshDetailTransactionEventCopyWithImpl<RefreshDetailTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshDetailTransactionEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DetailTransactionEvent.refresh(id: $id)';
}


}

/// @nodoc
abstract mixin class $RefreshDetailTransactionEventCopyWith<$Res> implements $DetailTransactionEventCopyWith<$Res> {
  factory $RefreshDetailTransactionEventCopyWith(RefreshDetailTransactionEvent value, $Res Function(RefreshDetailTransactionEvent) _then) = _$RefreshDetailTransactionEventCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$RefreshDetailTransactionEventCopyWithImpl<$Res>
    implements $RefreshDetailTransactionEventCopyWith<$Res> {
  _$RefreshDetailTransactionEventCopyWithImpl(this._self, this._then);

  final RefreshDetailTransactionEvent _self;
  final $Res Function(RefreshDetailTransactionEvent) _then;

/// Create a copy of DetailTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(RefreshDetailTransactionEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DeleteDetailTransactionEvent implements DetailTransactionEvent {
  const DeleteDetailTransactionEvent(this.id);
  

 final  int id;

/// Create a copy of DetailTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteDetailTransactionEventCopyWith<DeleteDetailTransactionEvent> get copyWith => _$DeleteDetailTransactionEventCopyWithImpl<DeleteDetailTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteDetailTransactionEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DetailTransactionEvent.delete(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteDetailTransactionEventCopyWith<$Res> implements $DetailTransactionEventCopyWith<$Res> {
  factory $DeleteDetailTransactionEventCopyWith(DeleteDetailTransactionEvent value, $Res Function(DeleteDetailTransactionEvent) _then) = _$DeleteDetailTransactionEventCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DeleteDetailTransactionEventCopyWithImpl<$Res>
    implements $DeleteDetailTransactionEventCopyWith<$Res> {
  _$DeleteDetailTransactionEventCopyWithImpl(this._self, this._then);

  final DeleteDetailTransactionEvent _self;
  final $Res Function(DeleteDetailTransactionEvent) _then;

/// Create a copy of DetailTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteDetailTransactionEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ResetDetailTransactionEvent implements DetailTransactionEvent {
  const ResetDetailTransactionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetDetailTransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTransactionEvent.reset()';
}


}




/// @nodoc
mixin _$DetailTransactionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTransactionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTransactionState()';
}


}

/// @nodoc
class $DetailTransactionStateCopyWith<$Res>  {
$DetailTransactionStateCopyWith(DetailTransactionState _, $Res Function(DetailTransactionState) __);
}


/// Adds pattern-matching-related methods to [DetailTransactionState].
extension DetailTransactionStatePatterns on DetailTransactionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DetailTransactionInitial value)?  initial,TResult Function( DetailTransactionLoading value)?  loading,TResult Function( DetailTransactionError value)?  error,TResult Function( DetailTransactionLoaded value)?  loaded,TResult Function( DetailTransactionDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DetailTransactionInitial() when initial != null:
return initial(_that);case DetailTransactionLoading() when loading != null:
return loading(_that);case DetailTransactionError() when error != null:
return error(_that);case DetailTransactionLoaded() when loaded != null:
return loaded(_that);case DetailTransactionDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DetailTransactionInitial value)  initial,required TResult Function( DetailTransactionLoading value)  loading,required TResult Function( DetailTransactionError value)  error,required TResult Function( DetailTransactionLoaded value)  loaded,required TResult Function( DetailTransactionDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case DetailTransactionInitial():
return initial(_that);case DetailTransactionLoading():
return loading(_that);case DetailTransactionError():
return error(_that);case DetailTransactionLoaded():
return loaded(_that);case DetailTransactionDeleted():
return deleted(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DetailTransactionInitial value)?  initial,TResult? Function( DetailTransactionLoading value)?  loading,TResult? Function( DetailTransactionError value)?  error,TResult? Function( DetailTransactionLoaded value)?  loaded,TResult? Function( DetailTransactionDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case DetailTransactionInitial() when initial != null:
return initial(_that);case DetailTransactionLoading() when loading != null:
return loading(_that);case DetailTransactionError() when error != null:
return error(_that);case DetailTransactionLoaded() when loaded != null:
return loaded(_that);case DetailTransactionDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( AppException failure)?  error,TResult Function( TransactionEntity transaction)?  loaded,TResult Function()?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DetailTransactionInitial() when initial != null:
return initial();case DetailTransactionLoading() when loading != null:
return loading();case DetailTransactionError() when error != null:
return error(_that.failure);case DetailTransactionLoaded() when loaded != null:
return loaded(_that.transaction);case DetailTransactionDeleted() when deleted != null:
return deleted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( AppException failure)  error,required TResult Function( TransactionEntity transaction)  loaded,required TResult Function()  deleted,}) {final _that = this;
switch (_that) {
case DetailTransactionInitial():
return initial();case DetailTransactionLoading():
return loading();case DetailTransactionError():
return error(_that.failure);case DetailTransactionLoaded():
return loaded(_that.transaction);case DetailTransactionDeleted():
return deleted();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( AppException failure)?  error,TResult? Function( TransactionEntity transaction)?  loaded,TResult? Function()?  deleted,}) {final _that = this;
switch (_that) {
case DetailTransactionInitial() when initial != null:
return initial();case DetailTransactionLoading() when loading != null:
return loading();case DetailTransactionError() when error != null:
return error(_that.failure);case DetailTransactionLoaded() when loaded != null:
return loaded(_that.transaction);case DetailTransactionDeleted() when deleted != null:
return deleted();case _:
  return null;

}
}

}

/// @nodoc


class DetailTransactionInitial implements DetailTransactionState {
  const DetailTransactionInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTransactionInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTransactionState.initial()';
}


}




/// @nodoc


class DetailTransactionLoading implements DetailTransactionState {
  const DetailTransactionLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTransactionLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTransactionState.loading()';
}


}




/// @nodoc


class DetailTransactionError implements DetailTransactionState {
  const DetailTransactionError({required this.failure});
  

 final  AppException failure;

/// Create a copy of DetailTransactionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailTransactionErrorCopyWith<DetailTransactionError> get copyWith => _$DetailTransactionErrorCopyWithImpl<DetailTransactionError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTransactionError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'DetailTransactionState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $DetailTransactionErrorCopyWith<$Res> implements $DetailTransactionStateCopyWith<$Res> {
  factory $DetailTransactionErrorCopyWith(DetailTransactionError value, $Res Function(DetailTransactionError) _then) = _$DetailTransactionErrorCopyWithImpl;
@useResult
$Res call({
 AppException failure
});




}
/// @nodoc
class _$DetailTransactionErrorCopyWithImpl<$Res>
    implements $DetailTransactionErrorCopyWith<$Res> {
  _$DetailTransactionErrorCopyWithImpl(this._self, this._then);

  final DetailTransactionError _self;
  final $Res Function(DetailTransactionError) _then;

/// Create a copy of DetailTransactionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(DetailTransactionError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppException,
  ));
}


}

/// @nodoc


class DetailTransactionLoaded implements DetailTransactionState {
  const DetailTransactionLoaded({required this.transaction});
  

 final  TransactionEntity transaction;

/// Create a copy of DetailTransactionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailTransactionLoadedCopyWith<DetailTransactionLoaded> get copyWith => _$DetailTransactionLoadedCopyWithImpl<DetailTransactionLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTransactionLoaded&&(identical(other.transaction, transaction) || other.transaction == transaction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transaction);
}

@override
String toString() {
    return 'DetailTransactionState.loaded(transaction: $transaction)';
}


}

/// @nodoc
abstract mixin class $DetailTransactionLoadedCopyWith<$Res> implements $DetailTransactionStateCopyWith<$Res> {
  factory $DetailTransactionLoadedCopyWith(DetailTransactionLoaded value, $Res Function(DetailTransactionLoaded) _then) = _$DetailTransactionLoadedCopyWithImpl;
@useResult
$Res call({
 TransactionEntity transaction
});




}
/// @nodoc
class _$DetailTransactionLoadedCopyWithImpl<$Res>
    implements $DetailTransactionLoadedCopyWith<$Res> {
  _$DetailTransactionLoadedCopyWithImpl(this._self, this._then);

  final DetailTransactionLoaded _self;
  final $Res Function(DetailTransactionLoaded) _then;

/// Create a copy of DetailTransactionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transaction = null,}) {
  return _then(DetailTransactionLoaded(
transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntity,
  ));
}


}

/// @nodoc


class DetailTransactionDeleted implements DetailTransactionState {
  const DetailTransactionDeleted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTransactionDeleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTransactionState.deleted()';
}


}




// dart format on
