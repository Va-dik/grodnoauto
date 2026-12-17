// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_modal_order_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateModalOrderInput {

 String get title; int get typeId; String? get phone; int? get productId; String? get message;
/// Create a copy of CreateModalOrderInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateModalOrderInputCopyWith<CreateModalOrderInput> get copyWith => _$CreateModalOrderInputCopyWithImpl<CreateModalOrderInput>(this as CreateModalOrderInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateModalOrderInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateModalOrderInput&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.typeId, _this.typeId) || other.typeId == _this.typeId)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as CreateModalOrderInput;
  return Object.hash(runtimeType,_this.title,_this.typeId,_this.phone,_this.productId,_this.message);
}

@override
String toString() {
  final _this = this as CreateModalOrderInput;
  return 'CreateModalOrderInput(title: ${_this.title}, typeId: ${_this.typeId}, phone: ${_this.phone}, productId: ${_this.productId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $CreateModalOrderInputCopyWith<$Res>  {
  factory $CreateModalOrderInputCopyWith(CreateModalOrderInput value, $Res Function(CreateModalOrderInput) _then) = _$CreateModalOrderInputCopyWithImpl;
@useResult
$Res call({
 String title, int typeId, String? phone, int? productId, String? message
});




}
/// @nodoc
class _$CreateModalOrderInputCopyWithImpl<$Res>
    implements $CreateModalOrderInputCopyWith<$Res> {
  _$CreateModalOrderInputCopyWithImpl(this._self, this._then);

  final CreateModalOrderInput _self;
  final $Res Function(CreateModalOrderInput) _then;

/// Create a copy of CreateModalOrderInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? typeId = null,Object? phone = freezed,Object? productId = freezed,Object? message = freezed,}) {
  return _then(CreateModalOrderInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,typeId: null == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as int,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateModalOrderInput].
extension CreateModalOrderInputPatterns on CreateModalOrderInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateModalOrderInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateModalOrderInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateModalOrderInput value)  $default,){
final _that = this;
switch (_that) {
case _CreateModalOrderInput():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateModalOrderInput value)?  $default,){
final _that = this;
switch (_that) {
case _CreateModalOrderInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  int typeId,  String? phone,  int? productId,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateModalOrderInput() when $default != null:
return $default(_that.title,_that.typeId,_that.phone,_that.productId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  int typeId,  String? phone,  int? productId,  String? message)  $default,) {final _that = this;
switch (_that) {
case _CreateModalOrderInput():
return $default(_that.title,_that.typeId,_that.phone,_that.productId,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  int typeId,  String? phone,  int? productId,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _CreateModalOrderInput() when $default != null:
return $default(_that.title,_that.typeId,_that.phone,_that.productId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CreateModalOrderInput implements CreateModalOrderInput {
  const _CreateModalOrderInput({required this.title, required this.typeId, this.phone, this.productId, this.message});
  

@override final  String title;
@override final  int typeId;
@override final  String? phone;
@override final  int? productId;
@override final  String? message;

/// Create a copy of CreateModalOrderInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateModalOrderInputCopyWith<_CreateModalOrderInput> get copyWith => __$CreateModalOrderInputCopyWithImpl<_CreateModalOrderInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateModalOrderInput&&(identical(other.title, title) || other.title == title)&&(identical(other.typeId, typeId) || other.typeId == typeId)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,typeId,phone,productId,message);
}

@override
String toString() {
    return 'CreateModalOrderInput(title: $title, typeId: $typeId, phone: $phone, productId: $productId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CreateModalOrderInputCopyWith<$Res> implements $CreateModalOrderInputCopyWith<$Res> {
  factory _$CreateModalOrderInputCopyWith(_CreateModalOrderInput value, $Res Function(_CreateModalOrderInput) _then) = __$CreateModalOrderInputCopyWithImpl;
@override @useResult
$Res call({
 String title, int typeId, String? phone, int? productId, String? message
});




}
/// @nodoc
class __$CreateModalOrderInputCopyWithImpl<$Res>
    implements _$CreateModalOrderInputCopyWith<$Res> {
  __$CreateModalOrderInputCopyWithImpl(this._self, this._then);

  final _CreateModalOrderInput _self;
  final $Res Function(_CreateModalOrderInput) _then;

/// Create a copy of CreateModalOrderInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? typeId = null,Object? phone = freezed,Object? productId = freezed,Object? message = freezed,}) {
  return _then(_CreateModalOrderInput(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,typeId: null == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as int,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
