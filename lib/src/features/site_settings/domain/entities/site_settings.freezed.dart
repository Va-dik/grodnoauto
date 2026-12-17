// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SiteSettings {

 String get phone; String get shortNumber; String get consultationPhone; String get feedbackPhone1; String get feedbackPhone2; String get emailService; String get emailMarketing; String get address; String get workTime; String get copyrightText; String get legalInfo;
/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteSettingsCopyWith<SiteSettings> get copyWith => _$SiteSettingsCopyWithImpl<SiteSettings>(this as SiteSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SiteSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteSettings&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.shortNumber, _this.shortNumber) || other.shortNumber == _this.shortNumber)&&(identical(other.consultationPhone, _this.consultationPhone) || other.consultationPhone == _this.consultationPhone)&&(identical(other.feedbackPhone1, _this.feedbackPhone1) || other.feedbackPhone1 == _this.feedbackPhone1)&&(identical(other.feedbackPhone2, _this.feedbackPhone2) || other.feedbackPhone2 == _this.feedbackPhone2)&&(identical(other.emailService, _this.emailService) || other.emailService == _this.emailService)&&(identical(other.emailMarketing, _this.emailMarketing) || other.emailMarketing == _this.emailMarketing)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.workTime, _this.workTime) || other.workTime == _this.workTime)&&(identical(other.copyrightText, _this.copyrightText) || other.copyrightText == _this.copyrightText)&&(identical(other.legalInfo, _this.legalInfo) || other.legalInfo == _this.legalInfo));
}


@override
int get hashCode {
  final _this = this as SiteSettings;
  return Object.hash(runtimeType,_this.phone,_this.shortNumber,_this.consultationPhone,_this.feedbackPhone1,_this.feedbackPhone2,_this.emailService,_this.emailMarketing,_this.address,_this.workTime,_this.copyrightText,_this.legalInfo);
}

@override
String toString() {
  final _this = this as SiteSettings;
  return 'SiteSettings(phone: ${_this.phone}, shortNumber: ${_this.shortNumber}, consultationPhone: ${_this.consultationPhone}, feedbackPhone1: ${_this.feedbackPhone1}, feedbackPhone2: ${_this.feedbackPhone2}, emailService: ${_this.emailService}, emailMarketing: ${_this.emailMarketing}, address: ${_this.address}, workTime: ${_this.workTime}, copyrightText: ${_this.copyrightText}, legalInfo: ${_this.legalInfo})';
}


}

/// @nodoc
abstract mixin class $SiteSettingsCopyWith<$Res>  {
  factory $SiteSettingsCopyWith(SiteSettings value, $Res Function(SiteSettings) _then) = _$SiteSettingsCopyWithImpl;
@useResult
$Res call({
 String phone, String shortNumber, String consultationPhone, String feedbackPhone1, String feedbackPhone2, String emailService, String emailMarketing, String address, String workTime, String copyrightText, String legalInfo
});




}
/// @nodoc
class _$SiteSettingsCopyWithImpl<$Res>
    implements $SiteSettingsCopyWith<$Res> {
  _$SiteSettingsCopyWithImpl(this._self, this._then);

  final SiteSettings _self;
  final $Res Function(SiteSettings) _then;

/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? shortNumber = null,Object? consultationPhone = null,Object? feedbackPhone1 = null,Object? feedbackPhone2 = null,Object? emailService = null,Object? emailMarketing = null,Object? address = null,Object? workTime = null,Object? copyrightText = null,Object? legalInfo = null,}) {
  return _then(SiteSettings(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,shortNumber: null == shortNumber ? _self.shortNumber : shortNumber // ignore: cast_nullable_to_non_nullable
as String,consultationPhone: null == consultationPhone ? _self.consultationPhone : consultationPhone // ignore: cast_nullable_to_non_nullable
as String,feedbackPhone1: null == feedbackPhone1 ? _self.feedbackPhone1 : feedbackPhone1 // ignore: cast_nullable_to_non_nullable
as String,feedbackPhone2: null == feedbackPhone2 ? _self.feedbackPhone2 : feedbackPhone2 // ignore: cast_nullable_to_non_nullable
as String,emailService: null == emailService ? _self.emailService : emailService // ignore: cast_nullable_to_non_nullable
as String,emailMarketing: null == emailMarketing ? _self.emailMarketing : emailMarketing // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,workTime: null == workTime ? _self.workTime : workTime // ignore: cast_nullable_to_non_nullable
as String,copyrightText: null == copyrightText ? _self.copyrightText : copyrightText // ignore: cast_nullable_to_non_nullable
as String,legalInfo: null == legalInfo ? _self.legalInfo : legalInfo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SiteSettings].
extension SiteSettingsPatterns on SiteSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteSettings value)  $default,){
final _that = this;
switch (_that) {
case _SiteSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteSettings value)?  $default,){
final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone,  String shortNumber,  String consultationPhone,  String feedbackPhone1,  String feedbackPhone2,  String emailService,  String emailMarketing,  String address,  String workTime,  String copyrightText,  String legalInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone,  String shortNumber,  String consultationPhone,  String feedbackPhone1,  String feedbackPhone2,  String emailService,  String emailMarketing,  String address,  String workTime,  String copyrightText,  String legalInfo)  $default,) {final _that = this;
switch (_that) {
case _SiteSettings():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone,  String shortNumber,  String consultationPhone,  String feedbackPhone1,  String feedbackPhone2,  String emailService,  String emailMarketing,  String address,  String workTime,  String copyrightText,  String legalInfo)?  $default,) {final _that = this;
switch (_that) {
case _SiteSettings() when $default != null:
return $default(_that.phone,_that.shortNumber,_that.consultationPhone,_that.feedbackPhone1,_that.feedbackPhone2,_that.emailService,_that.emailMarketing,_that.address,_that.workTime,_that.copyrightText,_that.legalInfo);case _:
  return null;

}
}

}

/// @nodoc


class _SiteSettings implements SiteSettings {
  const _SiteSettings({this.phone = '+375 (15) 255-00-00', this.shortNumber = '7791', this.consultationPhone = '+375 (15) 255-00-00', this.feedbackPhone1 = '+375 (29) 780-10-07', this.feedbackPhone2 = '+375 (29) 246-54-49', this.emailService = 'autoservis@grodnoauto.by', this.emailMarketing = 'market@grodnoauto.by', this.address = 'г. Гродно, пр-кт. Космонавтов, 68', this.workTime = 'с 08:00 по 20:00,\nбез выходных', this.copyrightText = '© 2000-2025. Все права защищены.', this.legalInfo = ''});
  

@override@JsonKey() final  String phone;
@override@JsonKey() final  String shortNumber;
@override@JsonKey() final  String consultationPhone;
@override@JsonKey() final  String feedbackPhone1;
@override@JsonKey() final  String feedbackPhone2;
@override@JsonKey() final  String emailService;
@override@JsonKey() final  String emailMarketing;
@override@JsonKey() final  String address;
@override@JsonKey() final  String workTime;
@override@JsonKey() final  String copyrightText;
@override@JsonKey() final  String legalInfo;

/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteSettingsCopyWith<_SiteSettings> get copyWith => __$SiteSettingsCopyWithImpl<_SiteSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteSettings&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.shortNumber, shortNumber) || other.shortNumber == shortNumber)&&(identical(other.consultationPhone, consultationPhone) || other.consultationPhone == consultationPhone)&&(identical(other.feedbackPhone1, feedbackPhone1) || other.feedbackPhone1 == feedbackPhone1)&&(identical(other.feedbackPhone2, feedbackPhone2) || other.feedbackPhone2 == feedbackPhone2)&&(identical(other.emailService, emailService) || other.emailService == emailService)&&(identical(other.emailMarketing, emailMarketing) || other.emailMarketing == emailMarketing)&&(identical(other.address, address) || other.address == address)&&(identical(other.workTime, workTime) || other.workTime == workTime)&&(identical(other.copyrightText, copyrightText) || other.copyrightText == copyrightText)&&(identical(other.legalInfo, legalInfo) || other.legalInfo == legalInfo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phone,shortNumber,consultationPhone,feedbackPhone1,feedbackPhone2,emailService,emailMarketing,address,workTime,copyrightText,legalInfo);
}

@override
String toString() {
    return 'SiteSettings(phone: $phone, shortNumber: $shortNumber, consultationPhone: $consultationPhone, feedbackPhone1: $feedbackPhone1, feedbackPhone2: $feedbackPhone2, emailService: $emailService, emailMarketing: $emailMarketing, address: $address, workTime: $workTime, copyrightText: $copyrightText, legalInfo: $legalInfo)';
}


}

/// @nodoc
abstract mixin class _$SiteSettingsCopyWith<$Res> implements $SiteSettingsCopyWith<$Res> {
  factory _$SiteSettingsCopyWith(_SiteSettings value, $Res Function(_SiteSettings) _then) = __$SiteSettingsCopyWithImpl;
@override @useResult
$Res call({
 String phone, String shortNumber, String consultationPhone, String feedbackPhone1, String feedbackPhone2, String emailService, String emailMarketing, String address, String workTime, String copyrightText, String legalInfo
});




}
/// @nodoc
class __$SiteSettingsCopyWithImpl<$Res>
    implements _$SiteSettingsCopyWith<$Res> {
  __$SiteSettingsCopyWithImpl(this._self, this._then);

  final _SiteSettings _self;
  final $Res Function(_SiteSettings) _then;

/// Create a copy of SiteSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? shortNumber = null,Object? consultationPhone = null,Object? feedbackPhone1 = null,Object? feedbackPhone2 = null,Object? emailService = null,Object? emailMarketing = null,Object? address = null,Object? workTime = null,Object? copyrightText = null,Object? legalInfo = null,}) {
  return _then(_SiteSettings(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,shortNumber: null == shortNumber ? _self.shortNumber : shortNumber // ignore: cast_nullable_to_non_nullable
as String,consultationPhone: null == consultationPhone ? _self.consultationPhone : consultationPhone // ignore: cast_nullable_to_non_nullable
as String,feedbackPhone1: null == feedbackPhone1 ? _self.feedbackPhone1 : feedbackPhone1 // ignore: cast_nullable_to_non_nullable
as String,feedbackPhone2: null == feedbackPhone2 ? _self.feedbackPhone2 : feedbackPhone2 // ignore: cast_nullable_to_non_nullable
as String,emailService: null == emailService ? _self.emailService : emailService // ignore: cast_nullable_to_non_nullable
as String,emailMarketing: null == emailMarketing ? _self.emailMarketing : emailMarketing // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,workTime: null == workTime ? _self.workTime : workTime // ignore: cast_nullable_to_non_nullable
as String,copyrightText: null == copyrightText ? _self.copyrightText : copyrightText // ignore: cast_nullable_to_non_nullable
as String,legalInfo: null == legalInfo ? _self.legalInfo : legalInfo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
