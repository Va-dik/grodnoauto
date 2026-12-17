// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bonus_program_text_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BonusProgramTextResponseDto {

 bool get success; BonusProgramTextDataDto? get data; String? get message;
/// Create a copy of BonusProgramTextResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BonusProgramTextResponseDtoCopyWith<BonusProgramTextResponseDto> get copyWith => _$BonusProgramTextResponseDtoCopyWithImpl<BonusProgramTextResponseDto>(this as BonusProgramTextResponseDto, _$identity);

  /// Serializes this BonusProgramTextResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BonusProgramTextResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BonusProgramTextResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BonusProgramTextResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data,_this.message);
}

@override
String toString() {
  final _this = this as BonusProgramTextResponseDto;
  return 'BonusProgramTextResponseDto(success: ${_this.success}, data: ${_this.data}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $BonusProgramTextResponseDtoCopyWith<$Res>  {
  factory $BonusProgramTextResponseDtoCopyWith(BonusProgramTextResponseDto value, $Res Function(BonusProgramTextResponseDto) _then) = _$BonusProgramTextResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, BonusProgramTextDataDto? data, String? message
});


$BonusProgramTextDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$BonusProgramTextResponseDtoCopyWithImpl<$Res>
    implements $BonusProgramTextResponseDtoCopyWith<$Res> {
  _$BonusProgramTextResponseDtoCopyWithImpl(this._self, this._then);

  final BonusProgramTextResponseDto _self;
  final $Res Function(BonusProgramTextResponseDto) _then;

/// Create a copy of BonusProgramTextResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(BonusProgramTextResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as BonusProgramTextDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BonusProgramTextResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BonusProgramTextDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $BonusProgramTextDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [BonusProgramTextResponseDto].
extension BonusProgramTextResponseDtoPatterns on BonusProgramTextResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BonusProgramTextResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BonusProgramTextResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BonusProgramTextResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _BonusProgramTextResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BonusProgramTextResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _BonusProgramTextResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  BonusProgramTextDataDto? data,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BonusProgramTextResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  BonusProgramTextDataDto? data,  String? message)  $default,) {final _that = this;
switch (_that) {
case _BonusProgramTextResponseDto():
return $default(_that.success,_that.data,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  BonusProgramTextDataDto? data,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _BonusProgramTextResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BonusProgramTextResponseDto implements BonusProgramTextResponseDto {
  const _BonusProgramTextResponseDto({required this.success, this.data, this.message});
  factory _BonusProgramTextResponseDto.fromJson(Map<String, dynamic> json) => _$BonusProgramTextResponseDtoFromJson(json);

@override final  bool success;
@override final  BonusProgramTextDataDto? data;
@override final  String? message;

/// Create a copy of BonusProgramTextResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BonusProgramTextResponseDtoCopyWith<_BonusProgramTextResponseDto> get copyWith => __$BonusProgramTextResponseDtoCopyWithImpl<_BonusProgramTextResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BonusProgramTextResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BonusProgramTextResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data,message);
}

@override
String toString() {
    return 'BonusProgramTextResponseDto(success: $success, data: $data, message: $message)';
}


}

/// @nodoc
abstract mixin class _$BonusProgramTextResponseDtoCopyWith<$Res> implements $BonusProgramTextResponseDtoCopyWith<$Res> {
  factory _$BonusProgramTextResponseDtoCopyWith(_BonusProgramTextResponseDto value, $Res Function(_BonusProgramTextResponseDto) _then) = __$BonusProgramTextResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, BonusProgramTextDataDto? data, String? message
});


@override $BonusProgramTextDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$BonusProgramTextResponseDtoCopyWithImpl<$Res>
    implements _$BonusProgramTextResponseDtoCopyWith<$Res> {
  __$BonusProgramTextResponseDtoCopyWithImpl(this._self, this._then);

  final _BonusProgramTextResponseDto _self;
  final $Res Function(_BonusProgramTextResponseDto) _then;

/// Create a copy of BonusProgramTextResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(_BonusProgramTextResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as BonusProgramTextDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BonusProgramTextResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BonusProgramTextDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $BonusProgramTextDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$BonusProgramTextDataDto {

 String get text;
/// Create a copy of BonusProgramTextDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BonusProgramTextDataDtoCopyWith<BonusProgramTextDataDto> get copyWith => _$BonusProgramTextDataDtoCopyWithImpl<BonusProgramTextDataDto>(this as BonusProgramTextDataDto, _$identity);

  /// Serializes this BonusProgramTextDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BonusProgramTextDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BonusProgramTextDataDto&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BonusProgramTextDataDto;
  return Object.hash(runtimeType,_this.text);
}

@override
String toString() {
  final _this = this as BonusProgramTextDataDto;
  return 'BonusProgramTextDataDto(text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $BonusProgramTextDataDtoCopyWith<$Res>  {
  factory $BonusProgramTextDataDtoCopyWith(BonusProgramTextDataDto value, $Res Function(BonusProgramTextDataDto) _then) = _$BonusProgramTextDataDtoCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$BonusProgramTextDataDtoCopyWithImpl<$Res>
    implements $BonusProgramTextDataDtoCopyWith<$Res> {
  _$BonusProgramTextDataDtoCopyWithImpl(this._self, this._then);

  final BonusProgramTextDataDto _self;
  final $Res Function(BonusProgramTextDataDto) _then;

/// Create a copy of BonusProgramTextDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,}) {
  return _then(BonusProgramTextDataDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BonusProgramTextDataDto].
extension BonusProgramTextDataDtoPatterns on BonusProgramTextDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BonusProgramTextDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BonusProgramTextDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BonusProgramTextDataDto value)  $default,){
final _that = this;
switch (_that) {
case _BonusProgramTextDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BonusProgramTextDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _BonusProgramTextDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BonusProgramTextDataDto() when $default != null:
return $default(_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text)  $default,) {final _that = this;
switch (_that) {
case _BonusProgramTextDataDto():
return $default(_that.text);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text)?  $default,) {final _that = this;
switch (_that) {
case _BonusProgramTextDataDto() when $default != null:
return $default(_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BonusProgramTextDataDto implements BonusProgramTextDataDto {
  const _BonusProgramTextDataDto({required this.text});
  factory _BonusProgramTextDataDto.fromJson(Map<String, dynamic> json) => _$BonusProgramTextDataDtoFromJson(json);

@override final  String text;

/// Create a copy of BonusProgramTextDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BonusProgramTextDataDtoCopyWith<_BonusProgramTextDataDto> get copyWith => __$BonusProgramTextDataDtoCopyWithImpl<_BonusProgramTextDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BonusProgramTextDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BonusProgramTextDataDto&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'BonusProgramTextDataDto(text: $text)';
}


}

/// @nodoc
abstract mixin class _$BonusProgramTextDataDtoCopyWith<$Res> implements $BonusProgramTextDataDtoCopyWith<$Res> {
  factory _$BonusProgramTextDataDtoCopyWith(_BonusProgramTextDataDto value, $Res Function(_BonusProgramTextDataDto) _then) = __$BonusProgramTextDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$BonusProgramTextDataDtoCopyWithImpl<$Res>
    implements _$BonusProgramTextDataDtoCopyWith<$Res> {
  __$BonusProgramTextDataDtoCopyWithImpl(this._self, this._then);

  final _BonusProgramTextDataDto _self;
  final $Res Function(_BonusProgramTextDataDto) _then;

/// Create a copy of BonusProgramTextDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_BonusProgramTextDataDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
