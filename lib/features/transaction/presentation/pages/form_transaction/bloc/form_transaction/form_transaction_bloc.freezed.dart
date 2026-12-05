// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'form_transaction_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FormTransactionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FormTransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FormTransactionEvent()';
}


}

/// @nodoc
class $FormTransactionEventCopyWith<$Res>  {
$FormTransactionEventCopyWith(FormTransactionEvent _, $Res Function(FormTransactionEvent) __);
}


/// Adds pattern-matching-related methods to [FormTransactionEvent].
extension FormTransactionEventPatterns on FormTransactionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedFormTransactionEvent value)?  started,TResult Function( TitleChangedFormEvent value)?  titleChanged,TResult Function( TypeChangedFormEvent value)?  typeChanged,TResult Function( CategoryChangedFormEvent value)?  categoryChanged,TResult Function( AmountChangedFormEvent value)?  amountChanged,TResult Function( DateChangedFormEvent value)?  dateChanged,TResult Function( NoteChangedFormEvent value)?  noteChanged,TResult Function( SubmittedFormTransactionEvent value)?  submitted,TResult Function( ResetFormTransactionEvent value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedFormTransactionEvent() when started != null:
return started(_that);case TitleChangedFormEvent() when titleChanged != null:
return titleChanged(_that);case TypeChangedFormEvent() when typeChanged != null:
return typeChanged(_that);case CategoryChangedFormEvent() when categoryChanged != null:
return categoryChanged(_that);case AmountChangedFormEvent() when amountChanged != null:
return amountChanged(_that);case DateChangedFormEvent() when dateChanged != null:
return dateChanged(_that);case NoteChangedFormEvent() when noteChanged != null:
return noteChanged(_that);case SubmittedFormTransactionEvent() when submitted != null:
return submitted(_that);case ResetFormTransactionEvent() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedFormTransactionEvent value)  started,required TResult Function( TitleChangedFormEvent value)  titleChanged,required TResult Function( TypeChangedFormEvent value)  typeChanged,required TResult Function( CategoryChangedFormEvent value)  categoryChanged,required TResult Function( AmountChangedFormEvent value)  amountChanged,required TResult Function( DateChangedFormEvent value)  dateChanged,required TResult Function( NoteChangedFormEvent value)  noteChanged,required TResult Function( SubmittedFormTransactionEvent value)  submitted,required TResult Function( ResetFormTransactionEvent value)  reset,}){
final _that = this;
switch (_that) {
case StartedFormTransactionEvent():
return started(_that);case TitleChangedFormEvent():
return titleChanged(_that);case TypeChangedFormEvent():
return typeChanged(_that);case CategoryChangedFormEvent():
return categoryChanged(_that);case AmountChangedFormEvent():
return amountChanged(_that);case DateChangedFormEvent():
return dateChanged(_that);case NoteChangedFormEvent():
return noteChanged(_that);case SubmittedFormTransactionEvent():
return submitted(_that);case ResetFormTransactionEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedFormTransactionEvent value)?  started,TResult? Function( TitleChangedFormEvent value)?  titleChanged,TResult? Function( TypeChangedFormEvent value)?  typeChanged,TResult? Function( CategoryChangedFormEvent value)?  categoryChanged,TResult? Function( AmountChangedFormEvent value)?  amountChanged,TResult? Function( DateChangedFormEvent value)?  dateChanged,TResult? Function( NoteChangedFormEvent value)?  noteChanged,TResult? Function( SubmittedFormTransactionEvent value)?  submitted,TResult? Function( ResetFormTransactionEvent value)?  reset,}){
final _that = this;
switch (_that) {
case StartedFormTransactionEvent() when started != null:
return started(_that);case TitleChangedFormEvent() when titleChanged != null:
return titleChanged(_that);case TypeChangedFormEvent() when typeChanged != null:
return typeChanged(_that);case CategoryChangedFormEvent() when categoryChanged != null:
return categoryChanged(_that);case AmountChangedFormEvent() when amountChanged != null:
return amountChanged(_that);case DateChangedFormEvent() when dateChanged != null:
return dateChanged(_that);case NoteChangedFormEvent() when noteChanged != null:
return noteChanged(_that);case SubmittedFormTransactionEvent() when submitted != null:
return submitted(_that);case ResetFormTransactionEvent() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? id)?  started,TResult Function( String title)?  titleChanged,TResult Function( TransactionType type)?  typeChanged,TResult Function( String? category)?  categoryChanged,TResult Function( String amount)?  amountChanged,TResult Function( DateTime date)?  dateChanged,TResult Function( String note)?  noteChanged,TResult Function()?  submitted,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedFormTransactionEvent() when started != null:
return started(_that.id);case TitleChangedFormEvent() when titleChanged != null:
return titleChanged(_that.title);case TypeChangedFormEvent() when typeChanged != null:
return typeChanged(_that.type);case CategoryChangedFormEvent() when categoryChanged != null:
return categoryChanged(_that.category);case AmountChangedFormEvent() when amountChanged != null:
return amountChanged(_that.amount);case DateChangedFormEvent() when dateChanged != null:
return dateChanged(_that.date);case NoteChangedFormEvent() when noteChanged != null:
return noteChanged(_that.note);case SubmittedFormTransactionEvent() when submitted != null:
return submitted();case ResetFormTransactionEvent() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? id)  started,required TResult Function( String title)  titleChanged,required TResult Function( TransactionType type)  typeChanged,required TResult Function( String? category)  categoryChanged,required TResult Function( String amount)  amountChanged,required TResult Function( DateTime date)  dateChanged,required TResult Function( String note)  noteChanged,required TResult Function()  submitted,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case StartedFormTransactionEvent():
return started(_that.id);case TitleChangedFormEvent():
return titleChanged(_that.title);case TypeChangedFormEvent():
return typeChanged(_that.type);case CategoryChangedFormEvent():
return categoryChanged(_that.category);case AmountChangedFormEvent():
return amountChanged(_that.amount);case DateChangedFormEvent():
return dateChanged(_that.date);case NoteChangedFormEvent():
return noteChanged(_that.note);case SubmittedFormTransactionEvent():
return submitted();case ResetFormTransactionEvent():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? id)?  started,TResult? Function( String title)?  titleChanged,TResult? Function( TransactionType type)?  typeChanged,TResult? Function( String? category)?  categoryChanged,TResult? Function( String amount)?  amountChanged,TResult? Function( DateTime date)?  dateChanged,TResult? Function( String note)?  noteChanged,TResult? Function()?  submitted,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case StartedFormTransactionEvent() when started != null:
return started(_that.id);case TitleChangedFormEvent() when titleChanged != null:
return titleChanged(_that.title);case TypeChangedFormEvent() when typeChanged != null:
return typeChanged(_that.type);case CategoryChangedFormEvent() when categoryChanged != null:
return categoryChanged(_that.category);case AmountChangedFormEvent() when amountChanged != null:
return amountChanged(_that.amount);case DateChangedFormEvent() when dateChanged != null:
return dateChanged(_that.date);case NoteChangedFormEvent() when noteChanged != null:
return noteChanged(_that.note);case SubmittedFormTransactionEvent() when submitted != null:
return submitted();case ResetFormTransactionEvent() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class StartedFormTransactionEvent implements FormTransactionEvent {
  const StartedFormTransactionEvent({this.id});
  

 final  int? id;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartedFormTransactionEventCopyWith<StartedFormTransactionEvent> get copyWith => _$StartedFormTransactionEventCopyWithImpl<StartedFormTransactionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedFormTransactionEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'FormTransactionEvent.started(id: $id)';
}


}

/// @nodoc
abstract mixin class $StartedFormTransactionEventCopyWith<$Res> implements $FormTransactionEventCopyWith<$Res> {
  factory $StartedFormTransactionEventCopyWith(StartedFormTransactionEvent value, $Res Function(StartedFormTransactionEvent) _then) = _$StartedFormTransactionEventCopyWithImpl;
@useResult
$Res call({
 int? id
});




}
/// @nodoc
class _$StartedFormTransactionEventCopyWithImpl<$Res>
    implements $StartedFormTransactionEventCopyWith<$Res> {
  _$StartedFormTransactionEventCopyWithImpl(this._self, this._then);

  final StartedFormTransactionEvent _self;
  final $Res Function(StartedFormTransactionEvent) _then;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = freezed,}) {
  return _then(StartedFormTransactionEvent(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class TitleChangedFormEvent implements FormTransactionEvent {
  const TitleChangedFormEvent(this.title);
  

 final  String title;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TitleChangedFormEventCopyWith<TitleChangedFormEvent> get copyWith => _$TitleChangedFormEventCopyWithImpl<TitleChangedFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TitleChangedFormEvent&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title);
}

@override
String toString() {
    return 'FormTransactionEvent.titleChanged(title: $title)';
}


}

/// @nodoc
abstract mixin class $TitleChangedFormEventCopyWith<$Res> implements $FormTransactionEventCopyWith<$Res> {
  factory $TitleChangedFormEventCopyWith(TitleChangedFormEvent value, $Res Function(TitleChangedFormEvent) _then) = _$TitleChangedFormEventCopyWithImpl;
@useResult
$Res call({
 String title
});




}
/// @nodoc
class _$TitleChangedFormEventCopyWithImpl<$Res>
    implements $TitleChangedFormEventCopyWith<$Res> {
  _$TitleChangedFormEventCopyWithImpl(this._self, this._then);

  final TitleChangedFormEvent _self;
  final $Res Function(TitleChangedFormEvent) _then;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,}) {
  return _then(TitleChangedFormEvent(
null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TypeChangedFormEvent implements FormTransactionEvent {
  const TypeChangedFormEvent(this.type);
  

 final  TransactionType type;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TypeChangedFormEventCopyWith<TypeChangedFormEvent> get copyWith => _$TypeChangedFormEventCopyWithImpl<TypeChangedFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TypeChangedFormEvent&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type);
}

@override
String toString() {
    return 'FormTransactionEvent.typeChanged(type: $type)';
}


}

/// @nodoc
abstract mixin class $TypeChangedFormEventCopyWith<$Res> implements $FormTransactionEventCopyWith<$Res> {
  factory $TypeChangedFormEventCopyWith(TypeChangedFormEvent value, $Res Function(TypeChangedFormEvent) _then) = _$TypeChangedFormEventCopyWithImpl;
@useResult
$Res call({
 TransactionType type
});




}
/// @nodoc
class _$TypeChangedFormEventCopyWithImpl<$Res>
    implements $TypeChangedFormEventCopyWith<$Res> {
  _$TypeChangedFormEventCopyWithImpl(this._self, this._then);

  final TypeChangedFormEvent _self;
  final $Res Function(TypeChangedFormEvent) _then;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(TypeChangedFormEvent(
null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,
  ));
}


}

/// @nodoc


class CategoryChangedFormEvent implements FormTransactionEvent {
  const CategoryChangedFormEvent(this.category);
  

 final  String? category;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryChangedFormEventCopyWith<CategoryChangedFormEvent> get copyWith => _$CategoryChangedFormEventCopyWithImpl<CategoryChangedFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryChangedFormEvent&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,category);
}

@override
String toString() {
    return 'FormTransactionEvent.categoryChanged(category: $category)';
}


}

/// @nodoc
abstract mixin class $CategoryChangedFormEventCopyWith<$Res> implements $FormTransactionEventCopyWith<$Res> {
  factory $CategoryChangedFormEventCopyWith(CategoryChangedFormEvent value, $Res Function(CategoryChangedFormEvent) _then) = _$CategoryChangedFormEventCopyWithImpl;
@useResult
$Res call({
 String? category
});




}
/// @nodoc
class _$CategoryChangedFormEventCopyWithImpl<$Res>
    implements $CategoryChangedFormEventCopyWith<$Res> {
  _$CategoryChangedFormEventCopyWithImpl(this._self, this._then);

  final CategoryChangedFormEvent _self;
  final $Res Function(CategoryChangedFormEvent) _then;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,}) {
  return _then(CategoryChangedFormEvent(
freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class AmountChangedFormEvent implements FormTransactionEvent {
  const AmountChangedFormEvent(this.amount);
  

 final  String amount;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AmountChangedFormEventCopyWith<AmountChangedFormEvent> get copyWith => _$AmountChangedFormEventCopyWithImpl<AmountChangedFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AmountChangedFormEvent&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,amount);
}

@override
String toString() {
    return 'FormTransactionEvent.amountChanged(amount: $amount)';
}


}

/// @nodoc
abstract mixin class $AmountChangedFormEventCopyWith<$Res> implements $FormTransactionEventCopyWith<$Res> {
  factory $AmountChangedFormEventCopyWith(AmountChangedFormEvent value, $Res Function(AmountChangedFormEvent) _then) = _$AmountChangedFormEventCopyWithImpl;
@useResult
$Res call({
 String amount
});




}
/// @nodoc
class _$AmountChangedFormEventCopyWithImpl<$Res>
    implements $AmountChangedFormEventCopyWith<$Res> {
  _$AmountChangedFormEventCopyWithImpl(this._self, this._then);

  final AmountChangedFormEvent _self;
  final $Res Function(AmountChangedFormEvent) _then;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,}) {
  return _then(AmountChangedFormEvent(
null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DateChangedFormEvent implements FormTransactionEvent {
  const DateChangedFormEvent(this.date);
  

 final  DateTime date;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DateChangedFormEventCopyWith<DateChangedFormEvent> get copyWith => _$DateChangedFormEventCopyWithImpl<DateChangedFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DateChangedFormEvent&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date);
}

@override
String toString() {
    return 'FormTransactionEvent.dateChanged(date: $date)';
}


}

/// @nodoc
abstract mixin class $DateChangedFormEventCopyWith<$Res> implements $FormTransactionEventCopyWith<$Res> {
  factory $DateChangedFormEventCopyWith(DateChangedFormEvent value, $Res Function(DateChangedFormEvent) _then) = _$DateChangedFormEventCopyWithImpl;
@useResult
$Res call({
 DateTime date
});




}
/// @nodoc
class _$DateChangedFormEventCopyWithImpl<$Res>
    implements $DateChangedFormEventCopyWith<$Res> {
  _$DateChangedFormEventCopyWithImpl(this._self, this._then);

  final DateChangedFormEvent _self;
  final $Res Function(DateChangedFormEvent) _then;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,}) {
  return _then(DateChangedFormEvent(
null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class NoteChangedFormEvent implements FormTransactionEvent {
  const NoteChangedFormEvent(this.note);
  

 final  String note;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteChangedFormEventCopyWith<NoteChangedFormEvent> get copyWith => _$NoteChangedFormEventCopyWithImpl<NoteChangedFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteChangedFormEvent&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,note);
}

@override
String toString() {
    return 'FormTransactionEvent.noteChanged(note: $note)';
}


}

/// @nodoc
abstract mixin class $NoteChangedFormEventCopyWith<$Res> implements $FormTransactionEventCopyWith<$Res> {
  factory $NoteChangedFormEventCopyWith(NoteChangedFormEvent value, $Res Function(NoteChangedFormEvent) _then) = _$NoteChangedFormEventCopyWithImpl;
@useResult
$Res call({
 String note
});




}
/// @nodoc
class _$NoteChangedFormEventCopyWithImpl<$Res>
    implements $NoteChangedFormEventCopyWith<$Res> {
  _$NoteChangedFormEventCopyWithImpl(this._self, this._then);

  final NoteChangedFormEvent _self;
  final $Res Function(NoteChangedFormEvent) _then;

/// Create a copy of FormTransactionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? note = null,}) {
  return _then(NoteChangedFormEvent(
null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SubmittedFormTransactionEvent implements FormTransactionEvent {
  const SubmittedFormTransactionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmittedFormTransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FormTransactionEvent.submitted()';
}


}




/// @nodoc


class ResetFormTransactionEvent implements FormTransactionEvent {
  const ResetFormTransactionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetFormTransactionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FormTransactionEvent.reset()';
}


}




/// @nodoc
mixin _$FormTransactionState {

 int? get id; String get title; TransactionType? get type; String? get category; String get amountInput; DateTime get date; String get note; bool get showErrors; FormTransactionStatus get status; String? get errorMessage; int get loadVersion;
/// Create a copy of FormTransactionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormTransactionStateCopyWith<FormTransactionState> get copyWith => _$FormTransactionStateCopyWithImpl<FormTransactionState>(this as FormTransactionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FormTransactionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormTransactionState&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amountInput, _this.amountInput) || other.amountInput == _this.amountInput)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.showErrors, _this.showErrors) || other.showErrors == _this.showErrors)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.loadVersion, _this.loadVersion) || other.loadVersion == _this.loadVersion));
}


@override
int get hashCode {
  final _this = this as FormTransactionState;
  return Object.hash(runtimeType,_this.id,_this.title,_this.type,_this.category,_this.amountInput,_this.date,_this.note,_this.showErrors,_this.status,_this.errorMessage,_this.loadVersion);
}

@override
String toString() {
  final _this = this as FormTransactionState;
  return 'FormTransactionState(id: ${_this.id}, title: ${_this.title}, type: ${_this.type}, category: ${_this.category}, amountInput: ${_this.amountInput}, date: ${_this.date}, note: ${_this.note}, showErrors: ${_this.showErrors}, status: ${_this.status}, errorMessage: ${_this.errorMessage}, loadVersion: ${_this.loadVersion})';
}


}

/// @nodoc
abstract mixin class $FormTransactionStateCopyWith<$Res>  {
  factory $FormTransactionStateCopyWith(FormTransactionState value, $Res Function(FormTransactionState) _then) = _$FormTransactionStateCopyWithImpl;
@useResult
$Res call({
 int? id, String title, TransactionType? type, String? category, String amountInput, DateTime date, String note, bool showErrors, FormTransactionStatus status, String? errorMessage, int loadVersion
});




}
/// @nodoc
class _$FormTransactionStateCopyWithImpl<$Res>
    implements $FormTransactionStateCopyWith<$Res> {
  _$FormTransactionStateCopyWithImpl(this._self, this._then);

  final FormTransactionState _self;
  final $Res Function(FormTransactionState) _then;

/// Create a copy of FormTransactionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = null,Object? type = freezed,Object? category = freezed,Object? amountInput = null,Object? date = null,Object? note = null,Object? showErrors = null,Object? status = null,Object? errorMessage = freezed,Object? loadVersion = null,}) {
  return _then(FormTransactionState(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,amountInput: null == amountInput ? _self.amountInput : amountInput // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,showErrors: null == showErrors ? _self.showErrors : showErrors // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FormTransactionStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,loadVersion: null == loadVersion ? _self.loadVersion : loadVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FormTransactionState].
extension FormTransactionStatePatterns on FormTransactionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FormTransactionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FormTransactionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FormTransactionState value)  $default,){
final _that = this;
switch (_that) {
case _FormTransactionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FormTransactionState value)?  $default,){
final _that = this;
switch (_that) {
case _FormTransactionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String title,  TransactionType? type,  String? category,  String amountInput,  DateTime date,  String note,  bool showErrors,  FormTransactionStatus status,  String? errorMessage,  int loadVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FormTransactionState() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.category,_that.amountInput,_that.date,_that.note,_that.showErrors,_that.status,_that.errorMessage,_that.loadVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String title,  TransactionType? type,  String? category,  String amountInput,  DateTime date,  String note,  bool showErrors,  FormTransactionStatus status,  String? errorMessage,  int loadVersion)  $default,) {final _that = this;
switch (_that) {
case _FormTransactionState():
return $default(_that.id,_that.title,_that.type,_that.category,_that.amountInput,_that.date,_that.note,_that.showErrors,_that.status,_that.errorMessage,_that.loadVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String title,  TransactionType? type,  String? category,  String amountInput,  DateTime date,  String note,  bool showErrors,  FormTransactionStatus status,  String? errorMessage,  int loadVersion)?  $default,) {final _that = this;
switch (_that) {
case _FormTransactionState() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.category,_that.amountInput,_that.date,_that.note,_that.showErrors,_that.status,_that.errorMessage,_that.loadVersion);case _:
  return null;

}
}

}

/// @nodoc


class _FormTransactionState extends FormTransactionState {
  const _FormTransactionState({this.id, this.title = '', this.type, this.category, this.amountInput = '', required this.date, this.note = '', this.showErrors = false, this.status = FormTransactionStatus.initial, this.errorMessage, this.loadVersion = 0}): super._();
  

@override final  int? id;
@override@JsonKey() final  String title;
@override final  TransactionType? type;
@override final  String? category;
@override@JsonKey() final  String amountInput;
@override final  DateTime date;
@override@JsonKey() final  String note;
@override@JsonKey() final  bool showErrors;
@override@JsonKey() final  FormTransactionStatus status;
@override final  String? errorMessage;
@override@JsonKey() final  int loadVersion;

/// Create a copy of FormTransactionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormTransactionStateCopyWith<_FormTransactionState> get copyWith => __$FormTransactionStateCopyWithImpl<_FormTransactionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormTransactionState&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.amountInput, amountInput) || other.amountInput == amountInput)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note)&&(identical(other.showErrors, showErrors) || other.showErrors == showErrors)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.loadVersion, loadVersion) || other.loadVersion == loadVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,type,category,amountInput,date,note,showErrors,status,errorMessage,loadVersion);
}

@override
String toString() {
    return 'FormTransactionState(id: $id, title: $title, type: $type, category: $category, amountInput: $amountInput, date: $date, note: $note, showErrors: $showErrors, status: $status, errorMessage: $errorMessage, loadVersion: $loadVersion)';
}


}

/// @nodoc
abstract mixin class _$FormTransactionStateCopyWith<$Res> implements $FormTransactionStateCopyWith<$Res> {
  factory _$FormTransactionStateCopyWith(_FormTransactionState value, $Res Function(_FormTransactionState) _then) = __$FormTransactionStateCopyWithImpl;
@override @useResult
$Res call({
 int? id, String title, TransactionType? type, String? category, String amountInput, DateTime date, String note, bool showErrors, FormTransactionStatus status, String? errorMessage, int loadVersion
});




}
/// @nodoc
class __$FormTransactionStateCopyWithImpl<$Res>
    implements _$FormTransactionStateCopyWith<$Res> {
  __$FormTransactionStateCopyWithImpl(this._self, this._then);

  final _FormTransactionState _self;
  final $Res Function(_FormTransactionState) _then;

/// Create a copy of FormTransactionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = null,Object? type = freezed,Object? category = freezed,Object? amountInput = null,Object? date = null,Object? note = null,Object? showErrors = null,Object? status = null,Object? errorMessage = freezed,Object? loadVersion = null,}) {
  return _then(_FormTransactionState(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,amountInput: null == amountInput ? _self.amountInput : amountInput // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,showErrors: null == showErrors ? _self.showErrors : showErrors // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FormTransactionStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,loadVersion: null == loadVersion ? _self.loadVersion : loadVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
