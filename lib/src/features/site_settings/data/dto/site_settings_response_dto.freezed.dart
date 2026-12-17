// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_settings_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SiteSettingsResponseDto {

 bool get success; SiteSettingsDataDto? get data; String? get message;
/// Create a copy of SiteSettingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteSettingsResponseDtoCopyWith<SiteSettingsResponseDto> get copyWith => _$SiteSettingsResponseDtoCopyWithImpl<SiteSettingsResponseDto>(this as SiteSettingsResponseDto, _$identity);

  /// Serializes this SiteSettingsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SiteSettingsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteSettingsResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SiteSettingsResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data,_this.message);
}

@override
String toString() {
  final _this = this as SiteSettingsResponseDto;
  return 'SiteSettingsResponseDto(success: ${_this.success}, data: ${_this.data}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $SiteSettingsResponseDtoCopyWith<$Res>  {
  factory $SiteSettingsResponseDtoCopyWith(SiteSettingsResponseDto value, $Res Function(SiteSettingsResponseDto) _then) = _$SiteSettingsResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, SiteSettingsDataDto? data, String? message
});


$SiteSettingsDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$SiteSettingsResponseDtoCopyWithImpl<$Res>
    implements $SiteSettingsResponseDtoCopyWith<$Res> {
  _$SiteSettingsResponseDtoCopyWithImpl(this._self, this._then);

  final SiteSettingsResponseDto _self;
  final $Res Function(SiteSettingsResponseDto) _then;

/// Create a copy of SiteSettingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(SiteSettingsResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SiteSettingsDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SiteSettingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteSettingsDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $SiteSettingsDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [SiteSettingsResponseDto].
extension SiteSettingsResponseDtoPatterns on SiteSettingsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteSettingsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteSettingsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteSettingsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _SiteSettingsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteSettingsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _SiteSettingsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  SiteSettingsDataDto? data,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteSettingsResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  SiteSettingsDataDto? data,  String? message)  $default,) {final _that = this;
switch (_that) {
case _SiteSettingsResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  SiteSettingsDataDto? data,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _SiteSettingsResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SiteSettingsResponseDto implements SiteSettingsResponseDto {
  const _SiteSettingsResponseDto({required this.success, this.data, this.message});
  factory _SiteSettingsResponseDto.fromJson(Map<String, dynamic> json) => _$SiteSettingsResponseDtoFromJson(json);

@override final  bool success;
@override final  SiteSettingsDataDto? data;
@override final  String? message;

/// Create a copy of SiteSettingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteSettingsResponseDtoCopyWith<_SiteSettingsResponseDto> get copyWith => __$SiteSettingsResponseDtoCopyWithImpl<_SiteSettingsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SiteSettingsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteSettingsResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data,message);
}

@override
String toString() {
    return 'SiteSettingsResponseDto(success: $success, data: $data, message: $message)';
}


}

/// @nodoc
abstract mixin class _$SiteSettingsResponseDtoCopyWith<$Res> implements $SiteSettingsResponseDtoCopyWith<$Res> {
  factory _$SiteSettingsResponseDtoCopyWith(_SiteSettingsResponseDto value, $Res Function(_SiteSettingsResponseDto) _then) = __$SiteSettingsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, SiteSettingsDataDto? data, String? message
});


@override $SiteSettingsDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$SiteSettingsResponseDtoCopyWithImpl<$Res>
    implements _$SiteSettingsResponseDtoCopyWith<$Res> {
  __$SiteSettingsResponseDtoCopyWithImpl(this._self, this._then);

  final _SiteSettingsResponseDto _self;
  final $Res Function(_SiteSettingsResponseDto) _then;

/// Create a copy of SiteSettingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(_SiteSettingsResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SiteSettingsDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SiteSettingsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteSettingsDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $SiteSettingsDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$SiteSettingsDataDto {

 SiteSettingsDto? get settings;
/// Create a copy of SiteSettingsDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteSettingsDataDtoCopyWith<SiteSettingsDataDto> get copyWith => _$SiteSettingsDataDtoCopyWithImpl<SiteSettingsDataDto>(this as SiteSettingsDataDto, _$identity);

  /// Serializes this SiteSettingsDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SiteSettingsDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteSettingsDataDto&&(identical(other.settings, _this.settings) || other.settings == _this.settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SiteSettingsDataDto;
  return Object.hash(runtimeType,_this.settings);
}

@override
String toString() {
  final _this = this as SiteSettingsDataDto;
  return 'SiteSettingsDataDto(settings: ${_this.settings})';
}


}

/// @nodoc
abstract mixin class $SiteSettingsDataDtoCopyWith<$Res>  {
  factory $SiteSettingsDataDtoCopyWith(SiteSettingsDataDto value, $Res Function(SiteSettingsDataDto) _then) = _$SiteSettingsDataDtoCopyWithImpl;
@useResult
$Res call({
 SiteSettingsDto? settings
});


$SiteSettingsDtoCopyWith<$Res>? get settings;

}
/// @nodoc
class _$SiteSettingsDataDtoCopyWithImpl<$Res>
    implements $SiteSettingsDataDtoCopyWith<$Res> {
  _$SiteSettingsDataDtoCopyWithImpl(this._self, this._then);

  final SiteSettingsDataDto _self;
  final $Res Function(SiteSettingsDataDto) _then;

/// Create a copy of SiteSettingsDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = freezed,}) {
  return _then(SiteSettingsDataDto(
settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as SiteSettingsDto?,
  ));
}
/// Create a copy of SiteSettingsDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteSettingsDtoCopyWith<$Res>? get settings {
    if (_self.settings == null) {
    return null;
  }

  return $SiteSettingsDtoCopyWith<$Res>(_self.settings!, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [SiteSettingsDataDto].
extension SiteSettingsDataDtoPatterns on SiteSettingsDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteSettingsDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteSettingsDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteSettingsDataDto value)  $default,){
final _that = this;
switch (_that) {
case _SiteSettingsDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteSettingsDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _SiteSettingsDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SiteSettingsDto? settings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteSettingsDataDto() when $default != null:
return $default(_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SiteSettingsDto? settings)  $default,) {final _that = this;
switch (_that) {
case _SiteSettingsDataDto():
return $default(_that.settings);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SiteSettingsDto? settings)?  $default,) {final _that = this;
switch (_that) {
case _SiteSettingsDataDto() when $default != null:
return $default(_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SiteSettingsDataDto implements SiteSettingsDataDto {
  const _SiteSettingsDataDto({this.settings});
  factory _SiteSettingsDataDto.fromJson(Map<String, dynamic> json) => _$SiteSettingsDataDtoFromJson(json);

@override final  SiteSettingsDto? settings;

/// Create a copy of SiteSettingsDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteSettingsDataDtoCopyWith<_SiteSettingsDataDto> get copyWith => __$SiteSettingsDataDtoCopyWithImpl<_SiteSettingsDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SiteSettingsDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteSettingsDataDto&&(identical(other.settings, settings) || other.settings == settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,settings);
}

@override
String toString() {
    return 'SiteSettingsDataDto(settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$SiteSettingsDataDtoCopyWith<$Res> implements $SiteSettingsDataDtoCopyWith<$Res> {
  factory _$SiteSettingsDataDtoCopyWith(_SiteSettingsDataDto value, $Res Function(_SiteSettingsDataDto) _then) = __$SiteSettingsDataDtoCopyWithImpl;
@override @useResult
$Res call({
 SiteSettingsDto? settings
});


@override $SiteSettingsDtoCopyWith<$Res>? get settings;

}
/// @nodoc
class __$SiteSettingsDataDtoCopyWithImpl<$Res>
    implements _$SiteSettingsDataDtoCopyWith<$Res> {
  __$SiteSettingsDataDtoCopyWithImpl(this._self, this._then);

  final _SiteSettingsDataDto _self;
  final $Res Function(_SiteSettingsDataDto) _then;

/// Create a copy of SiteSettingsDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = freezed,}) {
  return _then(_SiteSettingsDataDto(
settings: freezed == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as SiteSettingsDto?,
  ));
}

/// Create a copy of SiteSettingsDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SiteSettingsDtoCopyWith<$Res>? get settings {
    if (_self.settings == null) {
    return null;
  }

  return $SiteSettingsDtoCopyWith<$Res>(_self.settings!, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// @nodoc
mixin _$SiteSettingsDto {

 String? get phone;@JsonKey(name: 'short_number') String? get shortNumber;@JsonKey(name: 'consultation_phone') String? get consultationPhone;@JsonKey(name: 'feedback_phone_1') String? get feedbackPhone1;@JsonKey(name: 'feedback_phone_2') String? get feedbackPhone2;@JsonKey(name: 'email_service') String? get emailService;@JsonKey(name: 'email_marketing') String? get emailMarketing; String? get address;@JsonKey(name: 'work_time') String? get workTime;@JsonKey(name: 'copyright_text') String? get copyrightText;@JsonKey(name: 'legal_info') String? get legalInfo;
/// Create a copy of SiteSettingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteSettingsDtoCopyWith<SiteSettingsDto> get copyWith => _$SiteSettingsDtoCopyWithImpl<SiteSettingsDto>(this as SiteSettingsDto, _$identity);

  /// Serializes this SiteSettingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SiteSettingsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteSettingsDto&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.shortNumber, _this.shortNumber) || other.shortNumber == _this.shortNumber)&&(identical(other.consultationPhone, _this.consultationPhone) || other.consultationPhone == _this.consultationPhone)&&(identical(other.feedbackPhone1, _this.feedbackPhone1) || other.feedbackPhone1 == _this.feedbackPhone1)&&(identical(other.feedbackPhone2, _this.feedbackPhone2) || other.feedbackPhone2 == _this.feedbackPhone2)&&(identical(other.emailService, _this.emailService) || other.emailService == _this.emailService)&&(identical(other.emailMarketing, _this.emailMarketing) || other.emailMarketing == _this.emailMarketing)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.workTime, _this.workTime) || other.workTime == _this.workTime)&&(identical(other.copyrightText, _this.copyrightText) || other.copyrightText == _this.copyrightText)&&(identical(other.legalInfo, _this.legalInfo) || other.legalInfo == _this.legalInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SiteSettingsDto;
  return Object.hash(runtimeType,_this.phone,_this.shortNumber,_this.consultationPhone,_this.feedbackPhone1,_this.feedbackPhone2,_this.emailService,_this.emailMarketing,_this.address,_this.workTime,_this.copyrightText,_this.legalInfo);
}

@override
String toString() {
  final _this = this as SiteSettingsDto;
  return 'SiteSettingsDto(phone: ${_this.phone}, shortNumber: ${_this.shortNumber}, consultationPhone: ${_this.consultationPhone}, feedbackPhone1: ${_this.feedbackPhone1}, feedbackPhone2: ${_this.feedbackPhone2}, emailService: ${_this.emailService}, emailMarketing: ${_this.emailMarketing}, address: ${_this.address}, workTime: ${_this.workTime}, copyrightText: ${_this.copyrightText}, legalInfo: ${_this.legalInfo})';
}


}

/// @nodoc
abstract mixin class $SiteSettingsDtoCopyWith<$Res>  {
  factory $SiteSettingsDtoCopyWith(SiteSettingsDto value, $Res Function(SiteSettingsDto) _then) = _$SiteSettingsDtoCopyWithImpl;
@useResult
$Res call({
 String? phone,@JsonKey(name: 'short_number') String? shortNumber,@JsonKey(name: 'consultation_phone') String? consultationPhone,@JsonKey(name: 'feedback_phone_1') String? feedbackPhone1,@JsonKey(name: 'feedback_phone_2') String? feedbackPhone2,@JsonKey(name: 'email_service') String? emailService,@JsonKey(name: 'email_marketing') String? emailMarketing, String? address,@JsonKey(name: 'work_time') String? workTime,@JsonKey(name: 'copyright_text') String? copyrightText,@JsonKey(name: 'legal_info') String? legalInfo
});




}
/// @nodoc
class _$SiteSettingsDtoCopyWithImpl<$Res>
    implements $SiteSettingsDtoCopyWith<$Res> {
  _$SiteSettingsDtoCopyWithImpl(this._self, this._then);

  final SiteSettingsDto _self;
  final $Res Function(SiteSettingsDto) _then;

/// Create a copy of SiteSettingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = freezed,Object? shortNumber = freezed,Object? consultationPhone = freezed,Object? feedbackPhone1 = freezed,Object? feedbackPhone2 = freezed,Object? emailService = freezed,Object? emailMarketing = freezed,Object? address = freezed,Object? workTime = freezed,Object? copyrightText = freezed,Object? legalInfo = freezed,}) {
  return _then(SiteSettingsDto(
phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,shortNumber: freezed == shortNumber ? _self.shortNumber : shortNumber // ignore: cast_nullable_to_non_nullable
as String?,consultationPhone: freezed == consultationPhone ? _self.consultationPhone : consultationPhone // ignore: cast_nullable_to_non_nullable
as String?,feedbackPhone1: freezed == feedbackPhone1 ? _self.feedbackPhone1 : feedbackPhone1 // ignore: cast_nullable_to_non_nullable
as String?,feedbackPhone2: freezed == feedbackPhone2 ? _self.feedbackPhone2 : feedbackPhone2 // ignore: cast_nullable_to_non_nullable
as String?,emailService: freezed == emailService ? _self.emailService : emailService // ignore: cast_nullable_to_non_nullable
as String?,emailMarketing: freezed == emailMarketing ? _self.emailMarketing : emailMarketing // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,workTime: freezed == workTime ? _self.workTime : workTime // ignore: cast_nullable_to_non_nullable
as String?,copyrightText: freezed == copyrightText ? _self.copyrightText : copyrightText // ignore: cast_nullable_to_non_nullable
as String?,legalInfo: freezed == legalInfo ? _self.legalInfo : legalInfo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SiteSettingsDto].
extension SiteSettingsDtoPatterns on SiteSettingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteSettingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteSettingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteSettingsDto value)  $default,){
final _that = this;
switch (_that) {
case _SiteSettingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteSettingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _SiteSettingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? phone, @JsonKey(name: 'short_number')  String? shortNumber, @JsonKey(name: 'consultation_phone')  String? consultationPhone, @JsonKey(name: 'feedback_phone_1')  String? feedbackPhone1, @JsonKey(name: 'feedback_phone_2')  String? feedbackPhone2, @JsonKey(name: 'email_service')  String? emailService, @JsonKey(name: 'email_marketing')  String? emailMarketing,  String? address, @JsonKey(name: 'work_time')  String? workTime, @JsonKey(name: 'copyright_text')  String? copyrightText, @JsonKey(name: 'legal_info')  String? legalInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteSettingsDto() when $default != null:
return $default(_that.phone,_that.shortNumber,_that.consultationPhone,_that.feedbackPhone1,_that.feedbackPhone2,_that.emailService,_that.emailMarketing,_that.address,_that.workTime,_that.copyrightText,_that.legalInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? phone, @JsonKey(name: 'short_number')  String? shortNumber, @JsonKey(name: 'consultation_phone')  String? consultationPhone, @JsonKey(name: 'feedback_phone_1')  String? feedbackPhone1, @JsonKey(name: 'feedback_phone_2')  String? feedbackPhone2, @JsonKey(name: 'email_service')  String? emailService, @JsonKey(name: 'email_marketing')  String? emailMarketing,  String? address, @JsonKey(name: 'work_time')  String? workTime, @JsonKey(name: 'copyright_text')  String? copyrightText, @JsonKey(name: 'legal_info')  String? legalInfo)  $default,) {final _that = this;
switch (_that) {
case _SiteSettingsDto():
return $default(_that.phone,_that.shortNumber,_that.consultationPhone,_that.feedbackPhone1,_that.feedbackPhone2,_that.emailService,_that.emailMarketing,_that.address,_that.workTime,_that.copyrightText,_that.legalInfo);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? phone, @JsonKey(name: 'short_number')  String? shortNumber, @JsonKey(name: 'consultation_phone')  String? consultationPhone, @JsonKey(name: 'feedback_phone_1')  String? feedbackPhone1, @JsonKey(name: 'feedback_phone_2')  String? feedbackPhone2, @JsonKey(name: 'email_service')  String? emailService, @JsonKey(name: 'email_marketing')  String? emailMarketing,  String? address, @JsonKey(name: 'work_time')  String? workTime, @JsonKey(name: 'copyright_text')  String? copyrightText, @JsonKey(name: 'legal_info')  String? legalInfo)?  $default,) {final _that = this;
switch (_that) {
case _SiteSettingsDto() when $default != null:
return $default(_that.phone,_that.shortNumber,_that.consultationPhone,_that.feedbackPhone1,_that.feedbackPhone2,_that.emailService,_that.emailMarketing,_that.address,_that.workTime,_that.copyrightText,_that.legalInfo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SiteSettingsDto implements SiteSettingsDto {
  const _SiteSettingsDto({this.phone, @JsonKey(name: 'short_number') this.shortNumber, @JsonKey(name: 'consultation_phone') this.consultationPhone, @JsonKey(name: 'feedback_phone_1') this.feedbackPhone1, @JsonKey(name: 'feedback_phone_2') this.feedbackPhone2, @JsonKey(name: 'email_service') this.emailService, @JsonKey(name: 'email_marketing') this.emailMarketing, this.address, @JsonKey(name: 'work_time') this.workTime, @JsonKey(name: 'copyright_text') this.copyrightText, @JsonKey(name: 'legal_info') this.legalInfo});
  factory _SiteSettingsDto.fromJson(Map<String, dynamic> json) => _$SiteSettingsDtoFromJson(json);

@override final  String? phone;
@override@JsonKey(name: 'short_number') final  String? shortNumber;
@override@JsonKey(name: 'consultation_phone') final  String? consultationPhone;
@override@JsonKey(name: 'feedback_phone_1') final  String? feedbackPhone1;
@override@JsonKey(name: 'feedback_phone_2') final  String? feedbackPhone2;
@override@JsonKey(name: 'email_service') final  String? emailService;
@override@JsonKey(name: 'email_marketing') final  String? emailMarketing;
@override final  String? address;
@override@JsonKey(name: 'work_time') final  String? workTime;
@override@JsonKey(name: 'copyright_text') final  String? copyrightText;
@override@JsonKey(name: 'legal_info') final  String? legalInfo;

/// Create a copy of SiteSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteSettingsDtoCopyWith<_SiteSettingsDto> get copyWith => __$SiteSettingsDtoCopyWithImpl<_SiteSettingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SiteSettingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteSettingsDto&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.shortNumber, shortNumber) || other.shortNumber == shortNumber)&&(identical(other.consultationPhone, consultationPhone) || other.consultationPhone == consultationPhone)&&(identical(other.feedbackPhone1, feedbackPhone1) || other.feedbackPhone1 == feedbackPhone1)&&(identical(other.feedbackPhone2, feedbackPhone2) || other.feedbackPhone2 == feedbackPhone2)&&(identical(other.emailService, emailService) || other.emailService == emailService)&&(identical(other.emailMarketing, emailMarketing) || other.emailMarketing == emailMarketing)&&(identical(other.address, address) || other.address == address)&&(identical(other.workTime, workTime) || other.workTime == workTime)&&(identical(other.copyrightText, copyrightText) || other.copyrightText == copyrightText)&&(identical(other.legalInfo, legalInfo) || other.legalInfo == legalInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,phone,shortNumber,consultationPhone,feedbackPhone1,feedbackPhone2,emailService,emailMarketing,address,workTime,copyrightText,legalInfo);
}

@override
String toString() {
    return 'SiteSettingsDto(phone: $phone, shortNumber: $shortNumber, consultationPhone: $consultationPhone, feedbackPhone1: $feedbackPhone1, feedbackPhone2: $feedbackPhone2, emailService: $emailService, emailMarketing: $emailMarketing, address: $address, workTime: $workTime, copyrightText: $copyrightText, legalInfo: $legalInfo)';
}


}

/// @nodoc
abstract mixin class _$SiteSettingsDtoCopyWith<$Res> implements $SiteSettingsDtoCopyWith<$Res> {
  factory _$SiteSettingsDtoCopyWith(_SiteSettingsDto value, $Res Function(_SiteSettingsDto) _then) = __$SiteSettingsDtoCopyWithImpl;
@override @useResult
$Res call({
 String? phone,@JsonKey(name: 'short_number') String? shortNumber,@JsonKey(name: 'consultation_phone') String? consultationPhone,@JsonKey(name: 'feedback_phone_1') String? feedbackPhone1,@JsonKey(name: 'feedback_phone_2') String? feedbackPhone2,@JsonKey(name: 'email_service') String? emailService,@JsonKey(name: 'email_marketing') String? emailMarketing, String? address,@JsonKey(name: 'work_time') String? workTime,@JsonKey(name: 'copyright_text') String? copyrightText,@JsonKey(name: 'legal_info') String? legalInfo
});




}
/// @nodoc
class __$SiteSettingsDtoCopyWithImpl<$Res>
    implements _$SiteSettingsDtoCopyWith<$Res> {
  __$SiteSettingsDtoCopyWithImpl(this._self, this._then);

  final _SiteSettingsDto _self;
  final $Res Function(_SiteSettingsDto) _then;

/// Create a copy of SiteSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = freezed,Object? shortNumber = freezed,Object? consultationPhone = freezed,Object? feedbackPhone1 = freezed,Object? feedbackPhone2 = freezed,Object? emailService = freezed,Object? emailMarketing = freezed,Object? address = freezed,Object? workTime = freezed,Object? copyrightText = freezed,Object? legalInfo = freezed,}) {
  return _then(_SiteSettingsDto(
phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,shortNumber: freezed == shortNumber ? _self.shortNumber : shortNumber // ignore: cast_nullable_to_non_nullable
as String?,consultationPhone: freezed == consultationPhone ? _self.consultationPhone : consultationPhone // ignore: cast_nullable_to_non_nullable
as String?,feedbackPhone1: freezed == feedbackPhone1 ? _self.feedbackPhone1 : feedbackPhone1 // ignore: cast_nullable_to_non_nullable
as String?,feedbackPhone2: freezed == feedbackPhone2 ? _self.feedbackPhone2 : feedbackPhone2 // ignore: cast_nullable_to_non_nullable
as String?,emailService: freezed == emailService ? _self.emailService : emailService // ignore: cast_nullable_to_non_nullable
as String?,emailMarketing: freezed == emailMarketing ? _self.emailMarketing : emailMarketing // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,workTime: freezed == workTime ? _self.workTime : workTime // ignore: cast_nullable_to_non_nullable
as String?,copyrightText: freezed == copyrightText ? _self.copyrightText : copyrightText // ignore: cast_nullable_to_non_nullable
as String?,legalInfo: freezed == legalInfo ? _self.legalInfo : legalInfo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
