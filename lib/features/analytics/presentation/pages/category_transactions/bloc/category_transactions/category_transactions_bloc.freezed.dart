// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_transactions_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryTransactionsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTransactionsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryTransactionsEvent()';
}


}

/// @nodoc
class $CategoryTransactionsEventCopyWith<$Res>  {
$CategoryTransactionsEventCopyWith(CategoryTransactionsEvent _, $Res Function(CategoryTransactionsEvent) __);
}


/// Adds pattern-matching-related methods to [CategoryTransactionsEvent].
extension CategoryTransactionsEventPatterns on CategoryTransactionsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedCategoryTransactionsEvent value)?  started,TResult Function( RefreshCategoryTransactionsEvent value)?  refresh,TResult Function( ResetCategoryTransactionsEvent value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedCategoryTransactionsEvent() when started != null:
return started(_that);case RefreshCategoryTransactionsEvent() when refresh != null:
return refresh(_that);case ResetCategoryTransactionsEvent() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedCategoryTransactionsEvent value)  started,required TResult Function( RefreshCategoryTransactionsEvent value)  refresh,required TResult Function( ResetCategoryTransactionsEvent value)  reset,}){
final _that = this;
switch (_that) {
case StartedCategoryTransactionsEvent():
return started(_that);case RefreshCategoryTransactionsEvent():
return refresh(_that);case ResetCategoryTransactionsEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedCategoryTransactionsEvent value)?  started,TResult? Function( RefreshCategoryTransactionsEvent value)?  refresh,TResult? Function( ResetCategoryTransactionsEvent value)?  reset,}){
final _that = this;
switch (_that) {
case StartedCategoryTransactionsEvent() when started != null:
return started(_that);case RefreshCategoryTransactionsEvent() when refresh != null:
return refresh(_that);case ResetCategoryTransactionsEvent() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TransactionType type,  String category)?  started,TResult Function( TransactionType type,  String category)?  refresh,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedCategoryTransactionsEvent() when started != null:
return started(_that.type,_that.category);case RefreshCategoryTransactionsEvent() when refresh != null:
return refresh(_that.type,_that.category);case ResetCategoryTransactionsEvent() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TransactionType type,  String category)  started,required TResult Function( TransactionType type,  String category)  refresh,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case StartedCategoryTransactionsEvent():
return started(_that.type,_that.category);case RefreshCategoryTransactionsEvent():
return refresh(_that.type,_that.category);case ResetCategoryTransactionsEvent():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TransactionType type,  String category)?  started,TResult? Function( TransactionType type,  String category)?  refresh,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case StartedCategoryTransactionsEvent() when started != null:
return started(_that.type,_that.category);case RefreshCategoryTransactionsEvent() when refresh != null:
return refresh(_that.type,_that.category);case ResetCategoryTransactionsEvent() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class StartedCategoryTransactionsEvent implements CategoryTransactionsEvent {
  const StartedCategoryTransactionsEvent({required this.type, required this.category});
  

 final  TransactionType type;
 final  String category;

/// Create a copy of CategoryTransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartedCategoryTransactionsEventCopyWith<StartedCategoryTransactionsEvent> get copyWith => _$StartedCategoryTransactionsEventCopyWithImpl<StartedCategoryTransactionsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedCategoryTransactionsEvent&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,category);
}

@override
String toString() {
    return 'CategoryTransactionsEvent.started(type: $type, category: $category)';
}


}

/// @nodoc
abstract mixin class $StartedCategoryTransactionsEventCopyWith<$Res> implements $CategoryTransactionsEventCopyWith<$Res> {
  factory $StartedCategoryTransactionsEventCopyWith(StartedCategoryTransactionsEvent value, $Res Function(StartedCategoryTransactionsEvent) _then) = _$StartedCategoryTransactionsEventCopyWithImpl;
@useResult
$Res call({
 TransactionType type, String category
});




}
/// @nodoc
class _$StartedCategoryTransactionsEventCopyWithImpl<$Res>
    implements $StartedCategoryTransactionsEventCopyWith<$Res> {
  _$StartedCategoryTransactionsEventCopyWithImpl(this._self, this._then);

  final StartedCategoryTransactionsEvent _self;
  final $Res Function(StartedCategoryTransactionsEvent) _then;

/// Create a copy of CategoryTransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,Object? category = null,}) {
  return _then(StartedCategoryTransactionsEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RefreshCategoryTransactionsEvent implements CategoryTransactionsEvent {
  const RefreshCategoryTransactionsEvent({required this.type, required this.category});
  

 final  TransactionType type;
 final  String category;

/// Create a copy of CategoryTransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshCategoryTransactionsEventCopyWith<RefreshCategoryTransactionsEvent> get copyWith => _$RefreshCategoryTransactionsEventCopyWithImpl<RefreshCategoryTransactionsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshCategoryTransactionsEvent&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,category);
}

@override
String toString() {
    return 'CategoryTransactionsEvent.refresh(type: $type, category: $category)';
}


}

/// @nodoc
abstract mixin class $RefreshCategoryTransactionsEventCopyWith<$Res> implements $CategoryTransactionsEventCopyWith<$Res> {
  factory $RefreshCategoryTransactionsEventCopyWith(RefreshCategoryTransactionsEvent value, $Res Function(RefreshCategoryTransactionsEvent) _then) = _$RefreshCategoryTransactionsEventCopyWithImpl;
@useResult
$Res call({
 TransactionType type, String category
});




}
/// @nodoc
class _$RefreshCategoryTransactionsEventCopyWithImpl<$Res>
    implements $RefreshCategoryTransactionsEventCopyWith<$Res> {
  _$RefreshCategoryTransactionsEventCopyWithImpl(this._self, this._then);

  final RefreshCategoryTransactionsEvent _self;
  final $Res Function(RefreshCategoryTransactionsEvent) _then;

/// Create a copy of CategoryTransactionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,Object? category = null,}) {
  return _then(RefreshCategoryTransactionsEvent(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ResetCategoryTransactionsEvent implements CategoryTransactionsEvent {
  const ResetCategoryTransactionsEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetCategoryTransactionsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryTransactionsEvent.reset()';
}


}




/// @nodoc
mixin _$CategoryTransactionsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTransactionsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryTransactionsState()';
}


}

/// @nodoc
class $CategoryTransactionsStateCopyWith<$Res>  {
$CategoryTransactionsStateCopyWith(CategoryTransactionsState _, $Res Function(CategoryTransactionsState) __);
}


/// Adds pattern-matching-related methods to [CategoryTransactionsState].
extension CategoryTransactionsStatePatterns on CategoryTransactionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoryTransactionsInitial value)?  initial,TResult Function( CategoryTransactionsLoading value)?  loading,TResult Function( CategoryTransactionsError value)?  error,TResult Function( CategoryTransactionsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoryTransactionsInitial() when initial != null:
return initial(_that);case CategoryTransactionsLoading() when loading != null:
return loading(_that);case CategoryTransactionsError() when error != null:
return error(_that);case CategoryTransactionsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoryTransactionsInitial value)  initial,required TResult Function( CategoryTransactionsLoading value)  loading,required TResult Function( CategoryTransactionsError value)  error,required TResult Function( CategoryTransactionsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case CategoryTransactionsInitial():
return initial(_that);case CategoryTransactionsLoading():
return loading(_that);case CategoryTransactionsError():
return error(_that);case CategoryTransactionsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoryTransactionsInitial value)?  initial,TResult? Function( CategoryTransactionsLoading value)?  loading,TResult? Function( CategoryTransactionsError value)?  error,TResult? Function( CategoryTransactionsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case CategoryTransactionsInitial() when initial != null:
return initial(_that);case CategoryTransactionsLoading() when loading != null:
return loading(_that);case CategoryTransactionsError() when error != null:
return error(_that);case CategoryTransactionsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( AppException failure)?  error,TResult Function( List<TransactionEntity> transactions)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoryTransactionsInitial() when initial != null:
return initial();case CategoryTransactionsLoading() when loading != null:
return loading();case CategoryTransactionsError() when error != null:
return error(_that.failure);case CategoryTransactionsLoaded() when loaded != null:
return loaded(_that.transactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( AppException failure)  error,required TResult Function( List<TransactionEntity> transactions)  loaded,}) {final _that = this;
switch (_that) {
case CategoryTransactionsInitial():
return initial();case CategoryTransactionsLoading():
return loading();case CategoryTransactionsError():
return error(_that.failure);case CategoryTransactionsLoaded():
return loaded(_that.transactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( AppException failure)?  error,TResult? Function( List<TransactionEntity> transactions)?  loaded,}) {final _that = this;
switch (_that) {
case CategoryTransactionsInitial() when initial != null:
return initial();case CategoryTransactionsLoading() when loading != null:
return loading();case CategoryTransactionsError() when error != null:
return error(_that.failure);case CategoryTransactionsLoaded() when loaded != null:
return loaded(_that.transactions);case _:
  return null;

}
}

}

/// @nodoc


class CategoryTransactionsInitial implements CategoryTransactionsState {
  const CategoryTransactionsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTransactionsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryTransactionsState.initial()';
}


}




/// @nodoc


class CategoryTransactionsLoading implements CategoryTransactionsState {
  const CategoryTransactionsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTransactionsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CategoryTransactionsState.loading()';
}


}




/// @nodoc


class CategoryTransactionsError implements CategoryTransactionsState {
  const CategoryTransactionsError({required this.failure});
  

 final  AppException failure;

/// Create a copy of CategoryTransactionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTransactionsErrorCopyWith<CategoryTransactionsError> get copyWith => _$CategoryTransactionsErrorCopyWithImpl<CategoryTransactionsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTransactionsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CategoryTransactionsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CategoryTransactionsErrorCopyWith<$Res> implements $CategoryTransactionsStateCopyWith<$Res> {
  factory $CategoryTransactionsErrorCopyWith(CategoryTransactionsError value, $Res Function(CategoryTransactionsError) _then) = _$CategoryTransactionsErrorCopyWithImpl;
@useResult
$Res call({
 AppException failure
});




}
/// @nodoc
class _$CategoryTransactionsErrorCopyWithImpl<$Res>
    implements $CategoryTransactionsErrorCopyWith<$Res> {
  _$CategoryTransactionsErrorCopyWithImpl(this._self, this._then);

  final CategoryTransactionsError _self;
  final $Res Function(CategoryTransactionsError) _then;

/// Create a copy of CategoryTransactionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CategoryTransactionsError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppException,
  ));
}


}

/// @nodoc


class CategoryTransactionsLoaded implements CategoryTransactionsState {
  const CategoryTransactionsLoaded({required  List<TransactionEntity> transactions}): _transactions = transactions;
  

 final  List<TransactionEntity> _transactions;
 List<TransactionEntity> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}


/// Create a copy of CategoryTransactionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTransactionsLoadedCopyWith<CategoryTransactionsLoaded> get copyWith => _$CategoryTransactionsLoadedCopyWithImpl<CategoryTransactionsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTransactionsLoaded&&const DeepCollectionEquality().equals(other.transactions, _transactions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_transactions));
}

@override
String toString() {
    return 'CategoryTransactionsState.loaded(transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class $CategoryTransactionsLoadedCopyWith<$Res> implements $CategoryTransactionsStateCopyWith<$Res> {
  factory $CategoryTransactionsLoadedCopyWith(CategoryTransactionsLoaded value, $Res Function(CategoryTransactionsLoaded) _then) = _$CategoryTransactionsLoadedCopyWithImpl;
@useResult
$Res call({
 List<TransactionEntity> transactions
});




}
/// @nodoc
class _$CategoryTransactionsLoadedCopyWithImpl<$Res>
    implements $CategoryTransactionsLoadedCopyWith<$Res> {
  _$CategoryTransactionsLoadedCopyWithImpl(this._self, this._then);

  final CategoryTransactionsLoaded _self;
  final $Res Function(CategoryTransactionsLoaded) _then;

/// Create a copy of CategoryTransactionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transactions = null,}) {
  return _then(CategoryTransactionsLoaded(
transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionEntity>,
  ));
}


}

// dart format on
