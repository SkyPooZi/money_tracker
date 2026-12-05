// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeSummaryModel {

 double get totalIncome; double get totalExpense; List<TransactionModel> get recentTransactions;
/// Create a copy of HomeSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeSummaryModelCopyWith<HomeSummaryModel> get copyWith => _$HomeSummaryModelCopyWithImpl<HomeSummaryModel>(this as HomeSummaryModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeSummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeSummaryModel&&(identical(other.totalIncome, _this.totalIncome) || other.totalIncome == _this.totalIncome)&&(identical(other.totalExpense, _this.totalExpense) || other.totalExpense == _this.totalExpense)&&const DeepCollectionEquality().equals(other.recentTransactions, _this.recentTransactions));
}


@override
int get hashCode {
  final _this = this as HomeSummaryModel;
  return Object.hash(runtimeType,_this.totalIncome,_this.totalExpense,const DeepCollectionEquality().hash(_this.recentTransactions));
}

@override
String toString() {
  final _this = this as HomeSummaryModel;
  return 'HomeSummaryModel(totalIncome: ${_this.totalIncome}, totalExpense: ${_this.totalExpense}, recentTransactions: ${_this.recentTransactions})';
}


}

/// @nodoc
abstract mixin class $HomeSummaryModelCopyWith<$Res>  {
  factory $HomeSummaryModelCopyWith(HomeSummaryModel value, $Res Function(HomeSummaryModel) _then) = _$HomeSummaryModelCopyWithImpl;
@useResult
$Res call({
 double totalIncome, double totalExpense, List<TransactionModel> recentTransactions
});




}
/// @nodoc
class _$HomeSummaryModelCopyWithImpl<$Res>
    implements $HomeSummaryModelCopyWith<$Res> {
  _$HomeSummaryModelCopyWithImpl(this._self, this._then);

  final HomeSummaryModel _self;
  final $Res Function(HomeSummaryModel) _then;

/// Create a copy of HomeSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalIncome = null,Object? totalExpense = null,Object? recentTransactions = null,}) {
  return _then(HomeSummaryModel(
totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as double,recentTransactions: null == recentTransactions ? _self.recentTransactions : recentTransactions // ignore: cast_nullable_to_non_nullable
as List<TransactionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeSummaryModel].
extension HomeSummaryModelPatterns on HomeSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double totalIncome,  double totalExpense,  List<TransactionModel> recentTransactions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeSummaryModel() when $default != null:
return $default(_that.totalIncome,_that.totalExpense,_that.recentTransactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double totalIncome,  double totalExpense,  List<TransactionModel> recentTransactions)  $default,) {final _that = this;
switch (_that) {
case _HomeSummaryModel():
return $default(_that.totalIncome,_that.totalExpense,_that.recentTransactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double totalIncome,  double totalExpense,  List<TransactionModel> recentTransactions)?  $default,) {final _that = this;
switch (_that) {
case _HomeSummaryModel() when $default != null:
return $default(_that.totalIncome,_that.totalExpense,_that.recentTransactions);case _:
  return null;

}
}

}

/// @nodoc


class _HomeSummaryModel extends HomeSummaryModel {
  const _HomeSummaryModel({required this.totalIncome, required this.totalExpense, required  List<TransactionModel> recentTransactions}): _recentTransactions = recentTransactions,super._();
  

@override final  double totalIncome;
@override final  double totalExpense;
 final  List<TransactionModel> _recentTransactions;
@override List<TransactionModel> get recentTransactions {
  if (_recentTransactions is EqualUnmodifiableListView) return _recentTransactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentTransactions);
}


/// Create a copy of HomeSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeSummaryModelCopyWith<_HomeSummaryModel> get copyWith => __$HomeSummaryModelCopyWithImpl<_HomeSummaryModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeSummaryModel&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense)&&const DeepCollectionEquality().equals(other.recentTransactions, _recentTransactions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalIncome,totalExpense,const DeepCollectionEquality().hash(_recentTransactions));
}

@override
String toString() {
    return 'HomeSummaryModel(totalIncome: $totalIncome, totalExpense: $totalExpense, recentTransactions: $recentTransactions)';
}


}

/// @nodoc
abstract mixin class _$HomeSummaryModelCopyWith<$Res> implements $HomeSummaryModelCopyWith<$Res> {
  factory _$HomeSummaryModelCopyWith(_HomeSummaryModel value, $Res Function(_HomeSummaryModel) _then) = __$HomeSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 double totalIncome, double totalExpense, List<TransactionModel> recentTransactions
});




}
/// @nodoc
class __$HomeSummaryModelCopyWithImpl<$Res>
    implements _$HomeSummaryModelCopyWith<$Res> {
  __$HomeSummaryModelCopyWithImpl(this._self, this._then);

  final _HomeSummaryModel _self;
  final $Res Function(_HomeSummaryModel) _then;

/// Create a copy of HomeSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalIncome = null,Object? totalExpense = null,Object? recentTransactions = null,}) {
  return _then(_HomeSummaryModel(
totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as double,recentTransactions: null == recentTransactions ? _self._recentTransactions : recentTransactions // ignore: cast_nullable_to_non_nullable
as List<TransactionModel>,
  ));
}


}

// dart format on
