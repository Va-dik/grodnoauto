// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_dialog_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MessageDialogModel {

 String get title; String get description;
/// Create a copy of MessageDialogModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageDialogModelCopyWith<MessageDialogModel> get copyWith => _$MessageDialogModelCopyWithImpl<MessageDialogModel>(this as MessageDialogModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MessageDialogModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageDialogModel&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description));
}


@override
int get hashCode {
  final _this = this as MessageDialogModel;
  return Object.hash(runtimeType,_this.title,_this.description);
}

@override
String toString() {
  final _this = this as MessageDialogModel;
  return 'MessageDialogModel(title: ${_this.title}, description: ${_this.description})';
}


}

/// @nodoc
abstract mixin class $MessageDialogModelCopyWith<$Res>  {
  factory $MessageDialogModelCopyWith(MessageDialogModel value, $Res Function(MessageDialogModel) _then) = _$MessageDialogModelCopyWithImpl;
@useResult
$Res call({
 String title, String description
});




}
/// @nodoc
class _$MessageDialogModelCopyWithImpl<$Res>
    implements $MessageDialogModelCopyWith<$Res> {
  _$MessageDialogModelCopyWithImpl(this._self, this._then);

  final MessageDialogModel _self;
  final $Res Function(MessageDialogModel) _then;

/// Create a copy of MessageDialogModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageDialogModel].
extension MessageDialogModelPatterns on MessageDialogModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _MessageDialogSuccessModel value)?  success,TResult Function( _MessageDialogErrorModel value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageDialogSuccessModel() when success != null:
return success(_that);case _MessageDialogErrorModel() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _MessageDialogSuccessModel value)  success,required TResult Function( _MessageDialogErrorModel value)  error,}){
final _that = this;
switch (_that) {
case _MessageDialogSuccessModel():
return success(_that);case _MessageDialogErrorModel():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _MessageDialogSuccessModel value)?  success,TResult? Function( _MessageDialogErrorModel value)?  error,}){
final _that = this;
switch (_that) {
case _MessageDialogSuccessModel() when success != null:
return success(_that);case _MessageDialogErrorModel() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String title,  String description)?  success,TResult Function( String title,  String description)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageDialogSuccessModel() when success != null:
return success(_that.title,_that.description);case _MessageDialogErrorModel() when error != null:
return error(_that.title,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String title,  String description)  success,required TResult Function( String title,  String description)  error,}) {final _that = this;
switch (_that) {
case _MessageDialogSuccessModel():
return success(_that.title,_that.description);case _MessageDialogErrorModel():
return error(_that.title,_that.description);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String title,  String description)?  success,TResult? Function( String title,  String description)?  error,}) {final _that = this;
switch (_that) {
case _MessageDialogSuccessModel() when success != null:
return success(_that.title,_that.description);case _MessageDialogErrorModel() when error != null:
return error(_that.title,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _MessageDialogSuccessModel implements MessageDialogModel {
  const _MessageDialogSuccessModel({this.title = 'Успех', required this.description});
  

@override@JsonKey() final  String title;
@override final  String description;

/// Create a copy of MessageDialogModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageDialogSuccessModelCopyWith<_MessageDialogSuccessModel> get copyWith => __$MessageDialogSuccessModelCopyWithImpl<_MessageDialogSuccessModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageDialogSuccessModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,description);
}

@override
String toString() {
    return 'MessageDialogModel.success(title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class _$MessageDialogSuccessModelCopyWith<$Res> implements $MessageDialogModelCopyWith<$Res> {
  factory _$MessageDialogSuccessModelCopyWith(_MessageDialogSuccessModel value, $Res Function(_MessageDialogSuccessModel) _then) = __$MessageDialogSuccessModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String description
});




}
/// @nodoc
class __$MessageDialogSuccessModelCopyWithImpl<$Res>
    implements _$MessageDialogSuccessModelCopyWith<$Res> {
  __$MessageDialogSuccessModelCopyWithImpl(this._self, this._then);

  final _MessageDialogSuccessModel _self;
  final $Res Function(_MessageDialogSuccessModel) _then;

/// Create a copy of MessageDialogModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,}) {
  return _then(_MessageDialogSuccessModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MessageDialogErrorModel implements MessageDialogModel {
  const _MessageDialogErrorModel({this.title = 'Ошибка', required this.description});
  

@override@JsonKey() final  String title;
@override final  String description;

/// Create a copy of MessageDialogModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageDialogErrorModelCopyWith<_MessageDialogErrorModel> get copyWith => __$MessageDialogErrorModelCopyWithImpl<_MessageDialogErrorModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageDialogErrorModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,description);
}

@override
String toString() {
    return 'MessageDialogModel.error(title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class _$MessageDialogErrorModelCopyWith<$Res> implements $MessageDialogModelCopyWith<$Res> {
  factory _$MessageDialogErrorModelCopyWith(_MessageDialogErrorModel value, $Res Function(_MessageDialogErrorModel) _then) = __$MessageDialogErrorModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String description
});




}
/// @nodoc
class __$MessageDialogErrorModelCopyWithImpl<$Res>
    implements _$MessageDialogErrorModelCopyWith<$Res> {
  __$MessageDialogErrorModelCopyWithImpl(this._self, this._then);

  final _MessageDialogErrorModel _self;
  final $Res Function(_MessageDialogErrorModel) _then;

/// Create a copy of MessageDialogModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,}) {
  return _then(_MessageDialogErrorModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
