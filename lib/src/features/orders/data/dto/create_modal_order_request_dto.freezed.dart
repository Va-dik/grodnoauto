// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_modal_order_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateModalOrderRequestDto {

 String get title; int get typeId;@JsonKey(includeIfNull: false) String? get phone;@JsonKey(name: 'product_id', includeIfNull: false) int? get productId;@JsonKey(includeIfNull: false) String? get message;
/// Create a copy of CreateModalOrderRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateModalOrderRequestDtoCopyWith<CreateModalOrderRequestDto> get copyWith => _$CreateModalOrderRequestDtoCopyWithImpl<CreateModalOrderRequestDto>(this as CreateModalOrderRequestDto, _$identity);

  /// Serializes this CreateModalOrderRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateModalOrderRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateModalOrderRequestDto&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.typeId, _this.typeId) || other.typeId == _this.typeId)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateModalOrderRequestDto;
  return Object.hash(runtimeType,_this.title,_this.typeId,_this.phone,_this.productId,_this.message);
}

@override
String toString() {
  final _this = this as CreateModalOrderRequestDto;
  return 'CreateModalOrderRequestDto(title: ${_this.title}, typeId: ${_this.typeId}, phone: ${_this.phone}, productId: ${_this.productId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $CreateModalOrderRequestDtoCopyWith<$Res>  {
  factory $CreateModalOrderRequestDtoCopyWith(CreateModalOrderRequestDto value, $Res Function(CreateModalOrderRequestDto) _then) = _$CreateModalOrderRequestDtoCopyWithImpl;
@useResult
$Res call({
 String title, int typeId,@JsonKey(includeIfNull: false) String? phone,@JsonKey(name: 'product_id', includeIfNull: false) int? productId,@JsonKey(includeIfNull: false) String? message
});




}
/// @nodoc
class _$CreateModalOrderRequestDtoCopyWithImpl<$Res>
    implements $CreateModalOrderRequestDtoCopyWith<$Res> {
  _$CreateModalOrderRequestDtoCopyWithImpl(this._self, this._then);

  final CreateModalOrderRequestDto _self;
  final $Res Function(CreateModalOrderRequestDto) _then;

/// Create a copy of CreateModalOrderRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? typeId = null,Object? phone = freezed,Object? productId = freezed,Object? message = freezed,}) {
  return _then(CreateModalOrderRequestDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,typeId: null == typeId ? _self.typeId : typeId // ignore: cast_nullable_to_non_nullable
as int,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateModalOrderRequestDto].
extension CreateModalOrderRequestDtoPatterns on CreateModalOrderRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateModalOrderRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateModalOrderRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateModalOrderRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateModalOrderRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateModalOrderRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateModalOrderRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  int typeId, @JsonKey(includeIfNull: false)  String? phone, @JsonKey(name: 'product_id', includeIfNull: false)  int? productId, @JsonKey(includeIfNull: false)  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateModalOrderRequestDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  int typeId, @JsonKey(includeIfNull: false)  String? phone, @JsonKey(name: 'product_id', includeIfNull: false)  int? productId, @JsonKey(includeIfNull: false)  String? message)  $default,) {final _that = this;
switch (_that) {
case _CreateModalOrderRequestDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  int typeId, @JsonKey(includeIfNull: false)  String? phone, @JsonKey(name: 'product_id', includeIfNull: false)  int? productId, @JsonKey(includeIfNull: false)  String? message)?  $default,) {final _that = this;
switch (_that) {
case _CreateModalOrderRequestDto() when $default != null:
return $default(_that.title,_that.typeId,_that.phone,_that.productId,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateModalOrderRequestDto implements CreateModalOrderRequestDto {
  const _CreateModalOrderRequestDto({required this.title, required this.typeId, @JsonKey(includeIfNull: false) this.phone, @JsonKey(name: 'product_id', includeIfNull: false) this.productId, @JsonKey(includeIfNull: false) this.message});
  factory _CreateModalOrderRequestDto.fromJson(Map<String, dynamic> json) => _$CreateModalOrderRequestDtoFromJson(json);

@override final  String title;
@override final  int typeId;
@override@JsonKey(includeIfNull: false) final  String? phone;
@override@JsonKey(name: 'product_id', includeIfNull: false) final  int? productId;
@override@JsonKey(includeIfNull: false) final  String? message;

/// Create a copy of CreateModalOrderRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateModalOrderRequestDtoCopyWith<_CreateModalOrderRequestDto> get copyWith => __$CreateModalOrderRequestDtoCopyWithImpl<_CreateModalOrderRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateModalOrderRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateModalOrderRequestDto&&(identical(other.title, title) || other.title == title)&&(identical(other.typeId, typeId) || other.typeId == typeId)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,typeId,phone,productId,message);
}

@override
String toString() {
    return 'CreateModalOrderRequestDto(title: $title, typeId: $typeId, phone: $phone, productId: $productId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CreateModalOrderRequestDtoCopyWith<$Res> implements $CreateModalOrderRequestDtoCopyWith<$Res> {
  factory _$CreateModalOrderRequestDtoCopyWith(_CreateModalOrderRequestDto value, $Res Function(_CreateModalOrderRequestDto) _then) = __$CreateModalOrderRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String title, int typeId,@JsonKey(includeIfNull: false) String? phone,@JsonKey(name: 'product_id', includeIfNull: false) int? productId,@JsonKey(includeIfNull: false) String? message
});




}
/// @nodoc
class __$CreateModalOrderRequestDtoCopyWithImpl<$Res>
    implements _$CreateModalOrderRequestDtoCopyWith<$Res> {
  __$CreateModalOrderRequestDtoCopyWithImpl(this._self, this._then);

  final _CreateModalOrderRequestDto _self;
  final $Res Function(_CreateModalOrderRequestDto) _then;

/// Create a copy of CreateModalOrderRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? typeId = null,Object? phone = freezed,Object? productId = freezed,Object? message = freezed,}) {
  return _then(_CreateModalOrderRequestDto(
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
