// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_total_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CategoryTotalModel {

 String get type; String get category; double get total; int get count;
/// Create a copy of CategoryTotalModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTotalModelCopyWith<CategoryTotalModel> get copyWith => _$CategoryTotalModelCopyWithImpl<CategoryTotalModel>(this as CategoryTotalModel, _$identity);

  /// Serializes this CategoryTotalModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryTotalModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTotalModel&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryTotalModel;
  return Object.hash(runtimeType,_this.type,_this.category,_this.total,_this.count);
}

@override
String toString() {
  final _this = this as CategoryTotalModel;
  return 'CategoryTotalModel(type: ${_this.type}, category: ${_this.category}, total: ${_this.total}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $CategoryTotalModelCopyWith<$Res>  {
  factory $CategoryTotalModelCopyWith(CategoryTotalModel value, $Res Function(CategoryTotalModel) _then) = _$CategoryTotalModelCopyWithImpl;
@useResult
$Res call({
 String type, String category, double total, int count
});




}
/// @nodoc
class _$CategoryTotalModelCopyWithImpl<$Res>
    implements $CategoryTotalModelCopyWith<$Res> {
  _$CategoryTotalModelCopyWithImpl(this._self, this._then);

  final CategoryTotalModel _self;
  final $Res Function(CategoryTotalModel) _then;

/// Create a copy of CategoryTotalModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? category = null,Object? total = null,Object? count = null,}) {
  return _then(CategoryTotalModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryTotalModel].
extension CategoryTotalModelPatterns on CategoryTotalModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTotalModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTotalModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTotalModel value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTotalModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTotalModel value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTotalModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String category,  double total,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryTotalModel() when $default != null:
return $default(_that.type,_that.category,_that.total,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String category,  double total,  int count)  $default,) {final _that = this;
switch (_that) {
case _CategoryTotalModel():
return $default(_that.type,_that.category,_that.total,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String category,  double total,  int count)?  $default,) {final _that = this;
switch (_that) {
case _CategoryTotalModel() when $default != null:
return $default(_that.type,_that.category,_that.total,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryTotalModel extends CategoryTotalModel {
  const _CategoryTotalModel({required this.type, required this.category, required this.total, required this.count}): super._();
  factory _CategoryTotalModel.fromJson(Map<String, dynamic> json) => _$CategoryTotalModelFromJson(json);

@override final  String type;
@override final  String category;
@override final  double total;
@override final  int count;

/// Create a copy of CategoryTotalModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTotalModelCopyWith<_CategoryTotalModel> get copyWith => __$CategoryTotalModelCopyWithImpl<_CategoryTotalModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryTotalModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTotalModel&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.total, total) || other.total == total)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,category,total,count);
}

@override
String toString() {
    return 'CategoryTotalModel(type: $type, category: $category, total: $total, count: $count)';
}


}

/// @nodoc
abstract mixin class _$CategoryTotalModelCopyWith<$Res> implements $CategoryTotalModelCopyWith<$Res> {
  factory _$CategoryTotalModelCopyWith(_CategoryTotalModel value, $Res Function(_CategoryTotalModel) _then) = __$CategoryTotalModelCopyWithImpl;
@override @useResult
$Res call({
 String type, String category, double total, int count
});




}
/// @nodoc
class __$CategoryTotalModelCopyWithImpl<$Res>
    implements _$CategoryTotalModelCopyWith<$Res> {
  __$CategoryTotalModelCopyWithImpl(this._self, this._then);

  final _CategoryTotalModel _self;
  final $Res Function(_CategoryTotalModel) _then;

/// Create a copy of CategoryTotalModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? category = null,Object? total = null,Object? count = null,}) {
  return _then(_CategoryTotalModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
