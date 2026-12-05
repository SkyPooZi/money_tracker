// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditProfileEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EditProfileEvent()';
}


}

/// @nodoc
class $EditProfileEventCopyWith<$Res>  {
$EditProfileEventCopyWith(EditProfileEvent _, $Res Function(EditProfileEvent) __);
}


/// Adds pattern-matching-related methods to [EditProfileEvent].
extension EditProfileEventPatterns on EditProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedEditProfileEvent value)?  started,TResult Function( NameChangedEditProfileEvent value)?  nameChanged,TResult Function( DescriptionChangedEditProfileEvent value)?  descriptionChanged,TResult Function( SubmittedEditProfileEvent value)?  submitted,TResult Function( ResetEditProfileEvent value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedEditProfileEvent() when started != null:
return started(_that);case NameChangedEditProfileEvent() when nameChanged != null:
return nameChanged(_that);case DescriptionChangedEditProfileEvent() when descriptionChanged != null:
return descriptionChanged(_that);case SubmittedEditProfileEvent() when submitted != null:
return submitted(_that);case ResetEditProfileEvent() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedEditProfileEvent value)  started,required TResult Function( NameChangedEditProfileEvent value)  nameChanged,required TResult Function( DescriptionChangedEditProfileEvent value)  descriptionChanged,required TResult Function( SubmittedEditProfileEvent value)  submitted,required TResult Function( ResetEditProfileEvent value)  reset,}){
final _that = this;
switch (_that) {
case StartedEditProfileEvent():
return started(_that);case NameChangedEditProfileEvent():
return nameChanged(_that);case DescriptionChangedEditProfileEvent():
return descriptionChanged(_that);case SubmittedEditProfileEvent():
return submitted(_that);case ResetEditProfileEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedEditProfileEvent value)?  started,TResult? Function( NameChangedEditProfileEvent value)?  nameChanged,TResult? Function( DescriptionChangedEditProfileEvent value)?  descriptionChanged,TResult? Function( SubmittedEditProfileEvent value)?  submitted,TResult? Function( ResetEditProfileEvent value)?  reset,}){
final _that = this;
switch (_that) {
case StartedEditProfileEvent() when started != null:
return started(_that);case NameChangedEditProfileEvent() when nameChanged != null:
return nameChanged(_that);case DescriptionChangedEditProfileEvent() when descriptionChanged != null:
return descriptionChanged(_that);case SubmittedEditProfileEvent() when submitted != null:
return submitted(_that);case ResetEditProfileEvent() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String name)?  nameChanged,TResult Function( String description)?  descriptionChanged,TResult Function()?  submitted,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedEditProfileEvent() when started != null:
return started();case NameChangedEditProfileEvent() when nameChanged != null:
return nameChanged(_that.name);case DescriptionChangedEditProfileEvent() when descriptionChanged != null:
return descriptionChanged(_that.description);case SubmittedEditProfileEvent() when submitted != null:
return submitted();case ResetEditProfileEvent() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String name)  nameChanged,required TResult Function( String description)  descriptionChanged,required TResult Function()  submitted,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case StartedEditProfileEvent():
return started();case NameChangedEditProfileEvent():
return nameChanged(_that.name);case DescriptionChangedEditProfileEvent():
return descriptionChanged(_that.description);case SubmittedEditProfileEvent():
return submitted();case ResetEditProfileEvent():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String name)?  nameChanged,TResult? Function( String description)?  descriptionChanged,TResult? Function()?  submitted,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case StartedEditProfileEvent() when started != null:
return started();case NameChangedEditProfileEvent() when nameChanged != null:
return nameChanged(_that.name);case DescriptionChangedEditProfileEvent() when descriptionChanged != null:
return descriptionChanged(_that.description);case SubmittedEditProfileEvent() when submitted != null:
return submitted();case ResetEditProfileEvent() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class StartedEditProfileEvent implements EditProfileEvent {
  const StartedEditProfileEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedEditProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EditProfileEvent.started()';
}


}




/// @nodoc


class NameChangedEditProfileEvent implements EditProfileEvent {
  const NameChangedEditProfileEvent(this.name);
  

 final  String name;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NameChangedEditProfileEventCopyWith<NameChangedEditProfileEvent> get copyWith => _$NameChangedEditProfileEventCopyWithImpl<NameChangedEditProfileEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NameChangedEditProfileEvent&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'EditProfileEvent.nameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class $NameChangedEditProfileEventCopyWith<$Res> implements $EditProfileEventCopyWith<$Res> {
  factory $NameChangedEditProfileEventCopyWith(NameChangedEditProfileEvent value, $Res Function(NameChangedEditProfileEvent) _then) = _$NameChangedEditProfileEventCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$NameChangedEditProfileEventCopyWithImpl<$Res>
    implements $NameChangedEditProfileEventCopyWith<$Res> {
  _$NameChangedEditProfileEventCopyWithImpl(this._self, this._then);

  final NameChangedEditProfileEvent _self;
  final $Res Function(NameChangedEditProfileEvent) _then;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(NameChangedEditProfileEvent(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DescriptionChangedEditProfileEvent implements EditProfileEvent {
  const DescriptionChangedEditProfileEvent(this.description);
  

 final  String description;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DescriptionChangedEditProfileEventCopyWith<DescriptionChangedEditProfileEvent> get copyWith => _$DescriptionChangedEditProfileEventCopyWithImpl<DescriptionChangedEditProfileEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DescriptionChangedEditProfileEvent&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,description);
}

@override
String toString() {
    return 'EditProfileEvent.descriptionChanged(description: $description)';
}


}

/// @nodoc
abstract mixin class $DescriptionChangedEditProfileEventCopyWith<$Res> implements $EditProfileEventCopyWith<$Res> {
  factory $DescriptionChangedEditProfileEventCopyWith(DescriptionChangedEditProfileEvent value, $Res Function(DescriptionChangedEditProfileEvent) _then) = _$DescriptionChangedEditProfileEventCopyWithImpl;
@useResult
$Res call({
 String description
});




}
/// @nodoc
class _$DescriptionChangedEditProfileEventCopyWithImpl<$Res>
    implements $DescriptionChangedEditProfileEventCopyWith<$Res> {
  _$DescriptionChangedEditProfileEventCopyWithImpl(this._self, this._then);

  final DescriptionChangedEditProfileEvent _self;
  final $Res Function(DescriptionChangedEditProfileEvent) _then;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? description = null,}) {
  return _then(DescriptionChangedEditProfileEvent(
null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SubmittedEditProfileEvent implements EditProfileEvent {
  const SubmittedEditProfileEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmittedEditProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EditProfileEvent.submitted()';
}


}




/// @nodoc


class ResetEditProfileEvent implements EditProfileEvent {
  const ResetEditProfileEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetEditProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EditProfileEvent.reset()';
}


}




/// @nodoc
mixin _$EditProfileState {

 String get name; String get description; bool get showErrors; EditProfileStatus get status; int get loadVersion;
/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditProfileStateCopyWith<EditProfileState> get copyWith => _$EditProfileStateCopyWithImpl<EditProfileState>(this as EditProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileState&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.showErrors, _this.showErrors) || other.showErrors == _this.showErrors)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.loadVersion, _this.loadVersion) || other.loadVersion == _this.loadVersion));
}


@override
int get hashCode {
  final _this = this as EditProfileState;
  return Object.hash(runtimeType,_this.name,_this.description,_this.showErrors,_this.status,_this.loadVersion);
}

@override
String toString() {
  final _this = this as EditProfileState;
  return 'EditProfileState(name: ${_this.name}, description: ${_this.description}, showErrors: ${_this.showErrors}, status: ${_this.status}, loadVersion: ${_this.loadVersion})';
}


}

/// @nodoc
abstract mixin class $EditProfileStateCopyWith<$Res>  {
  factory $EditProfileStateCopyWith(EditProfileState value, $Res Function(EditProfileState) _then) = _$EditProfileStateCopyWithImpl;
@useResult
$Res call({
 String name, String description, bool showErrors, EditProfileStatus status, int loadVersion
});




}
/// @nodoc
class _$EditProfileStateCopyWithImpl<$Res>
    implements $EditProfileStateCopyWith<$Res> {
  _$EditProfileStateCopyWithImpl(this._self, this._then);

  final EditProfileState _self;
  final $Res Function(EditProfileState) _then;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? showErrors = null,Object? status = null,Object? loadVersion = null,}) {
  return _then(EditProfileState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,showErrors: null == showErrors ? _self.showErrors : showErrors // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EditProfileStatus,loadVersion: null == loadVersion ? _self.loadVersion : loadVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EditProfileState].
extension EditProfileStatePatterns on EditProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditProfileState value)  $default,){
final _that = this;
switch (_that) {
case _EditProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  bool showErrors,  EditProfileStatus status,  int loadVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
return $default(_that.name,_that.description,_that.showErrors,_that.status,_that.loadVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  bool showErrors,  EditProfileStatus status,  int loadVersion)  $default,) {final _that = this;
switch (_that) {
case _EditProfileState():
return $default(_that.name,_that.description,_that.showErrors,_that.status,_that.loadVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  bool showErrors,  EditProfileStatus status,  int loadVersion)?  $default,) {final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
return $default(_that.name,_that.description,_that.showErrors,_that.status,_that.loadVersion);case _:
  return null;

}
}

}

/// @nodoc


class _EditProfileState extends EditProfileState {
  const _EditProfileState({this.name = '', this.description = '', this.showErrors = false, this.status = EditProfileStatus.initial, this.loadVersion = 0}): super._();
  

@override@JsonKey() final  String name;
@override@JsonKey() final  String description;
@override@JsonKey() final  bool showErrors;
@override@JsonKey() final  EditProfileStatus status;
@override@JsonKey() final  int loadVersion;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditProfileStateCopyWith<_EditProfileState> get copyWith => __$EditProfileStateCopyWithImpl<_EditProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditProfileState&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.showErrors, showErrors) || other.showErrors == showErrors)&&(identical(other.status, status) || other.status == status)&&(identical(other.loadVersion, loadVersion) || other.loadVersion == loadVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,description,showErrors,status,loadVersion);
}

@override
String toString() {
    return 'EditProfileState(name: $name, description: $description, showErrors: $showErrors, status: $status, loadVersion: $loadVersion)';
}


}

/// @nodoc
abstract mixin class _$EditProfileStateCopyWith<$Res> implements $EditProfileStateCopyWith<$Res> {
  factory _$EditProfileStateCopyWith(_EditProfileState value, $Res Function(_EditProfileState) _then) = __$EditProfileStateCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, bool showErrors, EditProfileStatus status, int loadVersion
});




}
/// @nodoc
class __$EditProfileStateCopyWithImpl<$Res>
    implements _$EditProfileStateCopyWith<$Res> {
  __$EditProfileStateCopyWithImpl(this._self, this._then);

  final _EditProfileState _self;
  final $Res Function(_EditProfileState) _then;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? showErrors = null,Object? status = null,Object? loadVersion = null,}) {
  return _then(_EditProfileState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,showErrors: null == showErrors ? _self.showErrors : showErrors // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EditProfileStatus,loadVersion: null == loadVersion ? _self.loadVersion : loadVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
