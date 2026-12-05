// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_stats_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileStatsModel {

 int get totalTransactions; double get totalIncome; double get totalExpense;
/// Create a copy of ProfileStatsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStatsModelCopyWith<ProfileStatsModel> get copyWith => _$ProfileStatsModelCopyWithImpl<ProfileStatsModel>(this as ProfileStatsModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileStatsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileStatsModel&&(identical(other.totalTransactions, _this.totalTransactions) || other.totalTransactions == _this.totalTransactions)&&(identical(other.totalIncome, _this.totalIncome) || other.totalIncome == _this.totalIncome)&&(identical(other.totalExpense, _this.totalExpense) || other.totalExpense == _this.totalExpense));
}


@override
int get hashCode {
  final _this = this as ProfileStatsModel;
  return Object.hash(runtimeType,_this.totalTransactions,_this.totalIncome,_this.totalExpense);
}

@override
String toString() {
  final _this = this as ProfileStatsModel;
  return 'ProfileStatsModel(totalTransactions: ${_this.totalTransactions}, totalIncome: ${_this.totalIncome}, totalExpense: ${_this.totalExpense})';
}


}

/// @nodoc
abstract mixin class $ProfileStatsModelCopyWith<$Res>  {
  factory $ProfileStatsModelCopyWith(ProfileStatsModel value, $Res Function(ProfileStatsModel) _then) = _$ProfileStatsModelCopyWithImpl;
@useResult
$Res call({
 int totalTransactions, double totalIncome, double totalExpense
});




}
/// @nodoc
class _$ProfileStatsModelCopyWithImpl<$Res>
    implements $ProfileStatsModelCopyWith<$Res> {
  _$ProfileStatsModelCopyWithImpl(this._self, this._then);

  final ProfileStatsModel _self;
  final $Res Function(ProfileStatsModel) _then;

/// Create a copy of ProfileStatsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTransactions = null,Object? totalIncome = null,Object? totalExpense = null,}) {
  return _then(ProfileStatsModel(
totalTransactions: null == totalTransactions ? _self.totalTransactions : totalTransactions // ignore: cast_nullable_to_non_nullable
as int,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileStatsModel].
extension ProfileStatsModelPatterns on ProfileStatsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileStatsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileStatsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileStatsModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileStatsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileStatsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileStatsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalTransactions,  double totalIncome,  double totalExpense)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileStatsModel() when $default != null:
return $default(_that.totalTransactions,_that.totalIncome,_that.totalExpense);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalTransactions,  double totalIncome,  double totalExpense)  $default,) {final _that = this;
switch (_that) {
case _ProfileStatsModel():
return $default(_that.totalTransactions,_that.totalIncome,_that.totalExpense);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalTransactions,  double totalIncome,  double totalExpense)?  $default,) {final _that = this;
switch (_that) {
case _ProfileStatsModel() when $default != null:
return $default(_that.totalTransactions,_that.totalIncome,_that.totalExpense);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileStatsModel extends ProfileStatsModel {
  const _ProfileStatsModel({required this.totalTransactions, required this.totalIncome, required this.totalExpense}): super._();
  

@override final  int totalTransactions;
@override final  double totalIncome;
@override final  double totalExpense;

/// Create a copy of ProfileStatsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStatsModelCopyWith<_ProfileStatsModel> get copyWith => __$ProfileStatsModelCopyWithImpl<_ProfileStatsModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileStatsModel&&(identical(other.totalTransactions, totalTransactions) || other.totalTransactions == totalTransactions)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalTransactions,totalIncome,totalExpense);
}

@override
String toString() {
    return 'ProfileStatsModel(totalTransactions: $totalTransactions, totalIncome: $totalIncome, totalExpense: $totalExpense)';
}


}

/// @nodoc
abstract mixin class _$ProfileStatsModelCopyWith<$Res> implements $ProfileStatsModelCopyWith<$Res> {
  factory _$ProfileStatsModelCopyWith(_ProfileStatsModel value, $Res Function(_ProfileStatsModel) _then) = __$ProfileStatsModelCopyWithImpl;
@override @useResult
$Res call({
 int totalTransactions, double totalIncome, double totalExpense
});




}
/// @nodoc
class __$ProfileStatsModelCopyWithImpl<$Res>
    implements _$ProfileStatsModelCopyWith<$Res> {
  __$ProfileStatsModelCopyWithImpl(this._self, this._then);

  final _ProfileStatsModel _self;
  final $Res Function(_ProfileStatsModel) _then;

/// Create a copy of ProfileStatsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTransactions = null,Object? totalIncome = null,Object? totalExpense = null,}) {
  return _then(_ProfileStatsModel(
totalTransactions: null == totalTransactions ? _self.totalTransactions : totalTransactions // ignore: cast_nullable_to_non_nullable
as int,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome // ignore: cast_nullable_to_non_nullable
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
