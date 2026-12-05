// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionEvent()';
}


}

/// @nodoc
class $TransactionEventCopyWith<$Res>  {
$TransactionEventCopyWith(TransactionEvent _, $Res Function(TransactionEvent) __);
}


/// Adds pattern-matching-related methods to [TransactionEvent].
extension TransactionEventPatterns on TransactionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedTransactionEvent value)?  started,TResult Function( RefreshTransactionEvent value)?  refresh,TResult Function( DeleteTransactionEvent value)?  delete,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedTransactionEvent() when started != null:
return started(_that);case RefreshTransactionEvent() when refresh != null:
return refresh(_that);case DeleteTransactionEvent() when delete != null:
return delete(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedTransactionEvent value)  started,required TResult Function( RefreshTransactionEvent value)  refresh,required TResult Function( DeleteTransactionEvent value)  delete,}){
final _that = this;
switch (_that) {
case StartedTransactionEvent():
return started(_that);case RefreshTransactionEvent():
return refresh(_that);case DeleteTransactionEvent():
return delete(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedTransactionEvent value)?  started,TResult? Function( RefreshTransactionEvent value)?  refresh,TResult? Function( DeleteTransactionEvent value)?  delete,}){
final _that = this;
switch (_that) {
case StartedTransactionEvent() when started != null:
return started(_that);case RefreshTransactionEvent() when refresh != null:
return refresh(_that);case DeleteTransactionEvent() when delete != null:
return delete(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refresh,TResult Function( int id)?  delete,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedTransactionEvent() when started != null:
return started();case RefreshTransactionEvent() when refresh != null:
return refresh();case DeleteTransactionEvent() when delete != null:
return delete(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refresh,required TResult Function( int id)  delete,}) {final _that = this;
switch (_that) {
case StartedTransactionEvent():
return started();case RefreshTransactionEvent():
return refresh();case DeleteTransactionEvent():
return delete(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refresh,TResult? Function( int id)?  delete,}) {final _that = this;
switch (_that) {
case StartedTransactionEvent() when started != null:
return started();case RefreshTransactionEvent() when refresh != null:
return refresh();case DeleteTransactionEvent() when delete != null:
return delete(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class StartedTransactionEvent implements TransactionEvent {
  const StartedTransactionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedTransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionEvent.started()';
}


}




/// @nodoc


class RefreshTransactionEvent implements TransactionEvent {
  const RefreshTransactionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshTransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionEvent.refresh()';
}


}




/// @nodoc


class DeleteTransactionEvent implements TransactionEvent {
  const DeleteTransactionEvent(this.id);
  

 final  int id;

/// Create a copy of TransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteTransactionEventCopyWith<DeleteTransactionEvent> get copyWith => _$DeleteTransactionEventCopyWithImpl<DeleteTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteTransactionEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'TransactionEvent.delete(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteTransactionEventCopyWith<$Res> implements $TransactionEventCopyWith<$Res> {
  factory $DeleteTransactionEventCopyWith(DeleteTransactionEvent value, $Res Function(DeleteTransactionEvent) _then) = _$DeleteTransactionEventCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DeleteTransactionEventCopyWithImpl<$Res>
    implements $DeleteTransactionEventCopyWith<$Res> {
  _$DeleteTransactionEventCopyWithImpl(this._self, this._then);

  final DeleteTransactionEvent _self;
  final $Res Function(DeleteTransactionEvent) _then;

/// Create a copy of TransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteTransactionEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TransactionState {

 List<TransactionEntity> get listTransaction;
/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionStateCopyWith<TransactionState> get copyWith => _$TransactionStateCopyWithImpl<TransactionState>(this as TransactionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionState&&const DeepCollectionEquality().equals(other.listTransaction, _this.listTransaction));
}


@override
int get hashCode {
  final _this = this as TransactionState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.listTransaction));
}

@override
String toString() {
  final _this = this as TransactionState;
  return 'TransactionState(listTransaction: ${_this.listTransaction})';
}


}

/// @nodoc
abstract mixin class $TransactionStateCopyWith<$Res>  {
  factory $TransactionStateCopyWith(TransactionState value, $Res Function(TransactionState) _then) = _$TransactionStateCopyWithImpl;
@useResult
$Res call({
 List<TransactionEntity> listTransaction
});




}
/// @nodoc
class _$TransactionStateCopyWithImpl<$Res>
    implements $TransactionStateCopyWith<$Res> {
  _$TransactionStateCopyWithImpl(this._self, this._then);

  final TransactionState _self;
  final $Res Function(TransactionState) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listTransaction = null,}) {
  return _then(_self.copyWith(
listTransaction: null == listTransaction ? _self.listTransaction : listTransaction // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionState].
extension TransactionStatePatterns on TransactionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionInitial value)?  initial,TResult Function( TransactionLoading value)?  loading,TResult Function( TransactionError value)?  error,TResult Function( TransactionLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionInitial() when initial != null:
return initial(_that);case TransactionLoading() when loading != null:
return loading(_that);case TransactionError() when error != null:
return error(_that);case TransactionLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionInitial value)  initial,required TResult Function( TransactionLoading value)  loading,required TResult Function( TransactionError value)  error,required TResult Function( TransactionLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case TransactionInitial():
return initial(_that);case TransactionLoading():
return loading(_that);case TransactionError():
return error(_that);case TransactionLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionInitial value)?  initial,TResult? Function( TransactionLoading value)?  loading,TResult? Function( TransactionError value)?  error,TResult? Function( TransactionLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case TransactionInitial() when initial != null:
return initial(_that);case TransactionLoading() when loading != null:
return loading(_that);case TransactionError() when error != null:
return error(_that);case TransactionLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<TransactionEntity> listTransaction)?  initial,TResult Function( List<TransactionEntity> listTransaction)?  loading,TResult Function( AppException failure,  List<TransactionEntity> listTransaction)?  error,TResult Function( List<TransactionEntity> listTransaction,  TransactionAction action)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionInitial() when initial != null:
return initial(_that.listTransaction);case TransactionLoading() when loading != null:
return loading(_that.listTransaction);case TransactionError() when error != null:
return error(_that.failure,_that.listTransaction);case TransactionLoaded() when loaded != null:
return loaded(_that.listTransaction,_that.action);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<TransactionEntity> listTransaction)  initial,required TResult Function( List<TransactionEntity> listTransaction)  loading,required TResult Function( AppException failure,  List<TransactionEntity> listTransaction)  error,required TResult Function( List<TransactionEntity> listTransaction,  TransactionAction action)  loaded,}) {final _that = this;
switch (_that) {
case TransactionInitial():
return initial(_that.listTransaction);case TransactionLoading():
return loading(_that.listTransaction);case TransactionError():
return error(_that.failure,_that.listTransaction);case TransactionLoaded():
return loaded(_that.listTransaction,_that.action);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<TransactionEntity> listTransaction)?  initial,TResult? Function( List<TransactionEntity> listTransaction)?  loading,TResult? Function( AppException failure,  List<TransactionEntity> listTransaction)?  error,TResult? Function( List<TransactionEntity> listTransaction,  TransactionAction action)?  loaded,}) {final _that = this;
switch (_that) {
case TransactionInitial() when initial != null:
return initial(_that.listTransaction);case TransactionLoading() when loading != null:
return loading(_that.listTransaction);case TransactionError() when error != null:
return error(_that.failure,_that.listTransaction);case TransactionLoaded() when loaded != null:
return loaded(_that.listTransaction,_that.action);case _:
  return null;

}
}

}

/// @nodoc


class TransactionInitial implements TransactionState {
  const TransactionInitial({required  List<TransactionEntity> listTransaction}): _listTransaction = listTransaction;
  

 final  List<TransactionEntity> _listTransaction;
@override List<TransactionEntity> get listTransaction {
  if (_listTransaction is EqualUnmodifiableListView) return _listTransaction;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listTransaction);
}


/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionInitialCopyWith<TransactionInitial> get copyWith => _$TransactionInitialCopyWithImpl<TransactionInitial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionInitial&&const DeepCollectionEquality().equals(other.listTransaction, _listTransaction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_listTransaction));
}

@override
String toString() {
    return 'TransactionState.initial(listTransaction: $listTransaction)';
}


}

/// @nodoc
abstract mixin class $TransactionInitialCopyWith<$Res> implements $TransactionStateCopyWith<$Res> {
  factory $TransactionInitialCopyWith(TransactionInitial value, $Res Function(TransactionInitial) _then) = _$TransactionInitialCopyWithImpl;
@override @useResult
$Res call({
 List<TransactionEntity> listTransaction
});




}
/// @nodoc
class _$TransactionInitialCopyWithImpl<$Res>
    implements $TransactionInitialCopyWith<$Res> {
  _$TransactionInitialCopyWithImpl(this._self, this._then);

  final TransactionInitial _self;
  final $Res Function(TransactionInitial) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listTransaction = null,}) {
  return _then(TransactionInitial(
listTransaction: null == listTransaction ? _self._listTransaction : listTransaction // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,
  ));
}


}

/// @nodoc


class TransactionLoading implements TransactionState {
  const TransactionLoading({required  List<TransactionEntity> listTransaction}): _listTransaction = listTransaction;
  

 final  List<TransactionEntity> _listTransaction;
@override List<TransactionEntity> get listTransaction {
  if (_listTransaction is EqualUnmodifiableListView) return _listTransaction;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listTransaction);
}


/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionLoadingCopyWith<TransactionLoading> get copyWith => _$TransactionLoadingCopyWithImpl<TransactionLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionLoading&&const DeepCollectionEquality().equals(other.listTransaction, _listTransaction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_listTransaction));
}

@override
String toString() {
    return 'TransactionState.loading(listTransaction: $listTransaction)';
}


}

/// @nodoc
abstract mixin class $TransactionLoadingCopyWith<$Res> implements $TransactionStateCopyWith<$Res> {
  factory $TransactionLoadingCopyWith(TransactionLoading value, $Res Function(TransactionLoading) _then) = _$TransactionLoadingCopyWithImpl;
@override @useResult
$Res call({
 List<TransactionEntity> listTransaction
});




}
/// @nodoc
class _$TransactionLoadingCopyWithImpl<$Res>
    implements $TransactionLoadingCopyWith<$Res> {
  _$TransactionLoadingCopyWithImpl(this._self, this._then);

  final TransactionLoading _self;
  final $Res Function(TransactionLoading) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listTransaction = null,}) {
  return _then(TransactionLoading(
listTransaction: null == listTransaction ? _self._listTransaction : listTransaction // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,
  ));
}


}

/// @nodoc


class TransactionError implements TransactionState {
  const TransactionError({required this.failure, required  List<TransactionEntity> listTransaction}): _listTransaction = listTransaction;
  

 final  AppException failure;
 final  List<TransactionEntity> _listTransaction;
@override List<TransactionEntity> get listTransaction {
  if (_listTransaction is EqualUnmodifiableListView) return _listTransaction;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listTransaction);
}


/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionErrorCopyWith<TransactionError> get copyWith => _$TransactionErrorCopyWithImpl<TransactionError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionError&&(identical(other.failure, failure) || other.failure == failure)&&const DeepCollectionEquality().equals(other.listTransaction, _listTransaction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,const DeepCollectionEquality().hash(_listTransaction));
}

@override
String toString() {
    return 'TransactionState.error(failure: $failure, listTransaction: $listTransaction)';
}


}

/// @nodoc
abstract mixin class $TransactionErrorCopyWith<$Res> implements $TransactionStateCopyWith<$Res> {
  factory $TransactionErrorCopyWith(TransactionError value, $Res Function(TransactionError) _then) = _$TransactionErrorCopyWithImpl;
@override @useResult
$Res call({
 AppException failure, List<TransactionEntity> listTransaction
});




}
/// @nodoc
class _$TransactionErrorCopyWithImpl<$Res>
    implements $TransactionErrorCopyWith<$Res> {
  _$TransactionErrorCopyWithImpl(this._self, this._then);

  final TransactionError _self;
  final $Res Function(TransactionError) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? listTransaction = null,}) {
  return _then(TransactionError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppException,listTransaction: null == listTransaction ? _self._listTransaction : listTransaction // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,
  ));
}


}

/// @nodoc


class TransactionLoaded implements TransactionState {
  const TransactionLoaded({required  List<TransactionEntity> listTransaction, this.action = TransactionAction.none}): _listTransaction = listTransaction;
  

 final  List<TransactionEntity> _listTransaction;
@override List<TransactionEntity> get listTransaction {
  if (_listTransaction is EqualUnmodifiableListView) return _listTransaction;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listTransaction);
}

@JsonKey() final  TransactionAction action;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionLoadedCopyWith<TransactionLoaded> get copyWith => _$TransactionLoadedCopyWithImpl<TransactionLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionLoaded&&const DeepCollectionEquality().equals(other.listTransaction, _listTransaction)&&(identical(other.action, action) || other.action == action));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_listTransaction),action);
}

@override
String toString() {
    return 'TransactionState.loaded(listTransaction: $listTransaction, action: $action)';
}


}

/// @nodoc
abstract mixin class $TransactionLoadedCopyWith<$Res> implements $TransactionStateCopyWith<$Res> {
  factory $TransactionLoadedCopyWith(TransactionLoaded value, $Res Function(TransactionLoaded) _then) = _$TransactionLoadedCopyWithImpl;
@override @useResult
$Res call({
 List<TransactionEntity> listTransaction, TransactionAction action
});




}
/// @nodoc
class _$TransactionLoadedCopyWithImpl<$Res>
    implements $TransactionLoadedCopyWith<$Res> {
  _$TransactionLoadedCopyWithImpl(this._self, this._then);

  final TransactionLoaded _self;
  final $Res Function(TransactionLoaded) _then;

/// Create a copy of TransactionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listTransaction = null,Object? action = null,}) {
  return _then(TransactionLoaded(
listTransaction: null == listTransaction ? _self._listTransaction : listTransaction // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TransactionAction,
  ));
}


}

// dart format on
