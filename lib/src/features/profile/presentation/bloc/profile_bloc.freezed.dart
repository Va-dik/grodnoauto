// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Load value)?  load,TResult Function( _UpdateConsent value)?  updateConsent,TResult Function( _UploadAvatar value)?  uploadAvatar,TResult Function( _ChangeProfile value)?  changeProfile,TResult Function( _RequestPhoneChange value)?  requestPhoneChange,TResult Function( _VerifyPhoneChange value)?  verifyPhoneChange,TResult Function( _ResendPhoneCode value)?  resendPhoneCode,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _UpdateConsent() when updateConsent != null:
return updateConsent(_that);case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that);case _ChangeProfile() when changeProfile != null:
return changeProfile(_that);case _RequestPhoneChange() when requestPhoneChange != null:
return requestPhoneChange(_that);case _VerifyPhoneChange() when verifyPhoneChange != null:
return verifyPhoneChange(_that);case _ResendPhoneCode() when resendPhoneCode != null:
return resendPhoneCode(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Load value)  load,required TResult Function( _UpdateConsent value)  updateConsent,required TResult Function( _UploadAvatar value)  uploadAvatar,required TResult Function( _ChangeProfile value)  changeProfile,required TResult Function( _RequestPhoneChange value)  requestPhoneChange,required TResult Function( _VerifyPhoneChange value)  verifyPhoneChange,required TResult Function( _ResendPhoneCode value)  resendPhoneCode,}){
final _that = this;
switch (_that) {
case _Load():
return load(_that);case _UpdateConsent():
return updateConsent(_that);case _UploadAvatar():
return uploadAvatar(_that);case _ChangeProfile():
return changeProfile(_that);case _RequestPhoneChange():
return requestPhoneChange(_that);case _VerifyPhoneChange():
return verifyPhoneChange(_that);case _ResendPhoneCode():
return resendPhoneCode(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Load value)?  load,TResult? Function( _UpdateConsent value)?  updateConsent,TResult? Function( _UploadAvatar value)?  uploadAvatar,TResult? Function( _ChangeProfile value)?  changeProfile,TResult? Function( _RequestPhoneChange value)?  requestPhoneChange,TResult? Function( _VerifyPhoneChange value)?  verifyPhoneChange,TResult? Function( _ResendPhoneCode value)?  resendPhoneCode,}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _UpdateConsent() when updateConsent != null:
return updateConsent(_that);case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that);case _ChangeProfile() when changeProfile != null:
return changeProfile(_that);case _RequestPhoneChange() when requestPhoneChange != null:
return requestPhoneChange(_that);case _VerifyPhoneChange() when verifyPhoneChange != null:
return verifyPhoneChange(_that);case _ResendPhoneCode() when resendPhoneCode != null:
return resendPhoneCode(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function( ProfileConsent consent,  bool value)?  updateConsent,TResult Function( String filePath)?  uploadAvatar,TResult Function( ProfileChangeInput input)?  changeProfile,TResult Function( String phone)?  requestPhoneChange,TResult Function( String code)?  verifyPhoneChange,TResult Function()?  resendPhoneCode,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _UpdateConsent() when updateConsent != null:
return updateConsent(_that.consent,_that.value);case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that.filePath);case _ChangeProfile() when changeProfile != null:
return changeProfile(_that.input);case _RequestPhoneChange() when requestPhoneChange != null:
return requestPhoneChange(_that.phone);case _VerifyPhoneChange() when verifyPhoneChange != null:
return verifyPhoneChange(_that.code);case _ResendPhoneCode() when resendPhoneCode != null:
return resendPhoneCode();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function( ProfileConsent consent,  bool value)  updateConsent,required TResult Function( String filePath)  uploadAvatar,required TResult Function( ProfileChangeInput input)  changeProfile,required TResult Function( String phone)  requestPhoneChange,required TResult Function( String code)  verifyPhoneChange,required TResult Function()  resendPhoneCode,}) {final _that = this;
switch (_that) {
case _Load():
return load();case _UpdateConsent():
return updateConsent(_that.consent,_that.value);case _UploadAvatar():
return uploadAvatar(_that.filePath);case _ChangeProfile():
return changeProfile(_that.input);case _RequestPhoneChange():
return requestPhoneChange(_that.phone);case _VerifyPhoneChange():
return verifyPhoneChange(_that.code);case _ResendPhoneCode():
return resendPhoneCode();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function( ProfileConsent consent,  bool value)?  updateConsent,TResult? Function( String filePath)?  uploadAvatar,TResult? Function( ProfileChangeInput input)?  changeProfile,TResult? Function( String phone)?  requestPhoneChange,TResult? Function( String code)?  verifyPhoneChange,TResult? Function()?  resendPhoneCode,}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _UpdateConsent() when updateConsent != null:
return updateConsent(_that.consent,_that.value);case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that.filePath);case _ChangeProfile() when changeProfile != null:
return changeProfile(_that.input);case _RequestPhoneChange() when requestPhoneChange != null:
return requestPhoneChange(_that.phone);case _VerifyPhoneChange() when verifyPhoneChange != null:
return verifyPhoneChange(_that.code);case _ResendPhoneCode() when resendPhoneCode != null:
return resendPhoneCode();case _:
  return null;

}
}

}

/// @nodoc


class _Load implements ProfileEvent {
  const _Load();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Load);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.load()';
}


}




/// @nodoc


class _UpdateConsent implements ProfileEvent {
  const _UpdateConsent(this.consent, this.value);
  

 final  ProfileConsent consent;
 final  bool value;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateConsentCopyWith<_UpdateConsent> get copyWith => __$UpdateConsentCopyWithImpl<_UpdateConsent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateConsent&&(identical(other.consent, consent) || other.consent == consent)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,consent,value);
}

@override
String toString() {
    return 'ProfileEvent.updateConsent(consent: $consent, value: $value)';
}


}

/// @nodoc
abstract mixin class _$UpdateConsentCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$UpdateConsentCopyWith(_UpdateConsent value, $Res Function(_UpdateConsent) _then) = __$UpdateConsentCopyWithImpl;
@useResult
$Res call({
 ProfileConsent consent, bool value
});




}
/// @nodoc
class __$UpdateConsentCopyWithImpl<$Res>
    implements _$UpdateConsentCopyWith<$Res> {
  __$UpdateConsentCopyWithImpl(this._self, this._then);

  final _UpdateConsent _self;
  final $Res Function(_UpdateConsent) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? consent = null,Object? value = null,}) {
  return _then(_UpdateConsent(
null == consent ? _self.consent : consent // ignore: cast_nullable_to_non_nullable
as ProfileConsent,null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UploadAvatar implements ProfileEvent {
  const _UploadAvatar(this.filePath);
  

 final  String filePath;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadAvatarCopyWith<_UploadAvatar> get copyWith => __$UploadAvatarCopyWithImpl<_UploadAvatar>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadAvatar&&(identical(other.filePath, filePath) || other.filePath == filePath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filePath);
}

@override
String toString() {
    return 'ProfileEvent.uploadAvatar(filePath: $filePath)';
}


}

/// @nodoc
abstract mixin class _$UploadAvatarCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$UploadAvatarCopyWith(_UploadAvatar value, $Res Function(_UploadAvatar) _then) = __$UploadAvatarCopyWithImpl;
@useResult
$Res call({
 String filePath
});




}
/// @nodoc
class __$UploadAvatarCopyWithImpl<$Res>
    implements _$UploadAvatarCopyWith<$Res> {
  __$UploadAvatarCopyWithImpl(this._self, this._then);

  final _UploadAvatar _self;
  final $Res Function(_UploadAvatar) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filePath = null,}) {
  return _then(_UploadAvatar(
null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ChangeProfile implements ProfileEvent {
  const _ChangeProfile(this.input);
  

 final  ProfileChangeInput input;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeProfileCopyWith<_ChangeProfile> get copyWith => __$ChangeProfileCopyWithImpl<_ChangeProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeProfile&&(identical(other.input, input) || other.input == input));
}


@override
int get hashCode {
    return Object.hash(runtimeType,input);
}

@override
String toString() {
    return 'ProfileEvent.changeProfile(input: $input)';
}


}

/// @nodoc
abstract mixin class _$ChangeProfileCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$ChangeProfileCopyWith(_ChangeProfile value, $Res Function(_ChangeProfile) _then) = __$ChangeProfileCopyWithImpl;
@useResult
$Res call({
 ProfileChangeInput input
});


$ProfileChangeInputCopyWith<$Res> get input;

}
/// @nodoc
class __$ChangeProfileCopyWithImpl<$Res>
    implements _$ChangeProfileCopyWith<$Res> {
  __$ChangeProfileCopyWithImpl(this._self, this._then);

  final _ChangeProfile _self;
  final $Res Function(_ChangeProfile) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? input = null,}) {
  return _then(_ChangeProfile(
null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as ProfileChangeInput,
  ));
}

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileChangeInputCopyWith<$Res> get input {
  
  return $ProfileChangeInputCopyWith<$Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}
}

/// @nodoc


class _RequestPhoneChange implements ProfileEvent {
  const _RequestPhoneChange(this.phone);
  

 final  String phone;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestPhoneChangeCopyWith<_RequestPhoneChange> get copyWith => __$RequestPhoneChangeCopyWithImpl<_RequestPhoneChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestPhoneChange&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phone);
}

@override
String toString() {
    return 'ProfileEvent.requestPhoneChange(phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$RequestPhoneChangeCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$RequestPhoneChangeCopyWith(_RequestPhoneChange value, $Res Function(_RequestPhoneChange) _then) = __$RequestPhoneChangeCopyWithImpl;
@useResult
$Res call({
 String phone
});




}
/// @nodoc
class __$RequestPhoneChangeCopyWithImpl<$Res>
    implements _$RequestPhoneChangeCopyWith<$Res> {
  __$RequestPhoneChangeCopyWithImpl(this._self, this._then);

  final _RequestPhoneChange _self;
  final $Res Function(_RequestPhoneChange) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phone = null,}) {
  return _then(_RequestPhoneChange(
null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _VerifyPhoneChange implements ProfileEvent {
  const _VerifyPhoneChange(this.code);
  

 final  String code;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyPhoneChangeCopyWith<_VerifyPhoneChange> get copyWith => __$VerifyPhoneChangeCopyWithImpl<_VerifyPhoneChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyPhoneChange&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'ProfileEvent.verifyPhoneChange(code: $code)';
}


}

/// @nodoc
abstract mixin class _$VerifyPhoneChangeCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$VerifyPhoneChangeCopyWith(_VerifyPhoneChange value, $Res Function(_VerifyPhoneChange) _then) = __$VerifyPhoneChangeCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class __$VerifyPhoneChangeCopyWithImpl<$Res>
    implements _$VerifyPhoneChangeCopyWith<$Res> {
  __$VerifyPhoneChangeCopyWithImpl(this._self, this._then);

  final _VerifyPhoneChange _self;
  final $Res Function(_VerifyPhoneChange) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(_VerifyPhoneChange(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ResendPhoneCode implements ProfileEvent {
  const _ResendPhoneCode();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResendPhoneCode);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.resendPhoneCode()';
}


}




/// @nodoc
mixin _$ProfileState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState()';
}


}

/// @nodoc
class $ProfileStateCopyWith<$Res>  {
$ProfileStateCopyWith(ProfileState _, $Res Function(ProfileState) __);
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Ready value)?  ready,TResult Function( _PhoneCodeSent value)?  phoneCodeSent,TResult Function( _PhoneUpdated value)?  phoneUpdated,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _PhoneCodeSent() when phoneCodeSent != null:
return phoneCodeSent(_that);case _PhoneUpdated() when phoneUpdated != null:
return phoneUpdated(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Ready value)  ready,required TResult Function( _PhoneCodeSent value)  phoneCodeSent,required TResult Function( _PhoneUpdated value)  phoneUpdated,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Ready():
return ready(_that);case _PhoneCodeSent():
return phoneCodeSent(_that);case _PhoneUpdated():
return phoneUpdated(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Ready value)?  ready,TResult? Function( _PhoneCodeSent value)?  phoneCodeSent,TResult? Function( _PhoneUpdated value)?  phoneUpdated,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _PhoneCodeSent() when phoneCodeSent != null:
return phoneCodeSent(_that);case _PhoneUpdated() when phoneUpdated != null:
return phoneUpdated(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( Profile profile,  ProfileCounts counts,  bool isBusy,  String? message)?  ready,TResult Function( Profile profile,  ProfileCounts counts,  String message,  bool isBusy)?  phoneCodeSent,TResult Function( Profile profile,  ProfileCounts counts,  String message)?  phoneUpdated,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.profile,_that.counts,_that.isBusy,_that.message);case _PhoneCodeSent() when phoneCodeSent != null:
return phoneCodeSent(_that.profile,_that.counts,_that.message,_that.isBusy);case _PhoneUpdated() when phoneUpdated != null:
return phoneUpdated(_that.profile,_that.counts,_that.message);case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( Profile profile,  ProfileCounts counts,  bool isBusy,  String? message)  ready,required TResult Function( Profile profile,  ProfileCounts counts,  String message,  bool isBusy)  phoneCodeSent,required TResult Function( Profile profile,  ProfileCounts counts,  String message)  phoneUpdated,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Ready():
return ready(_that.profile,_that.counts,_that.isBusy,_that.message);case _PhoneCodeSent():
return phoneCodeSent(_that.profile,_that.counts,_that.message,_that.isBusy);case _PhoneUpdated():
return phoneUpdated(_that.profile,_that.counts,_that.message);case _Error():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( Profile profile,  ProfileCounts counts,  bool isBusy,  String? message)?  ready,TResult? Function( Profile profile,  ProfileCounts counts,  String message,  bool isBusy)?  phoneCodeSent,TResult? Function( Profile profile,  ProfileCounts counts,  String message)?  phoneUpdated,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.profile,_that.counts,_that.isBusy,_that.message);case _PhoneCodeSent() when phoneCodeSent != null:
return phoneCodeSent(_that.profile,_that.counts,_that.message,_that.isBusy);case _PhoneUpdated() when phoneUpdated != null:
return phoneUpdated(_that.profile,_that.counts,_that.message);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProfileState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.initial()';
}


}




/// @nodoc


class _Loading implements ProfileState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.loading()';
}


}




/// @nodoc


class _Ready implements ProfileState {
  const _Ready(this.profile, this.counts, {this.isBusy = false, this.message});
  

 final  Profile profile;
 final  ProfileCounts counts;
@JsonKey() final  bool isBusy;
 final  String? message;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.isBusy, isBusy) || other.isBusy == isBusy)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile,counts,isBusy,message);
}

@override
String toString() {
    return 'ProfileState.ready(profile: $profile, counts: $counts, isBusy: $isBusy, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 Profile profile, ProfileCounts counts, bool isBusy, String? message
});


$ProfileCopyWith<$Res> get profile;$ProfileCountsCopyWith<$Res> get counts;

}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,Object? counts = null,Object? isBusy = null,Object? message = freezed,}) {
  return _then(_Ready(
null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile,null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ProfileCounts,isBusy: null == isBusy ? _self.isBusy : isBusy // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res> get profile {
  
  return $ProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCountsCopyWith<$Res> get counts {
  
  return $ProfileCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

/// @nodoc


class _PhoneCodeSent implements ProfileState {
  const _PhoneCodeSent(this.profile, this.counts, this.message, {this.isBusy = false});
  

 final  Profile profile;
 final  ProfileCounts counts;
 final  String message;
@JsonKey() final  bool isBusy;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneCodeSentCopyWith<_PhoneCodeSent> get copyWith => __$PhoneCodeSentCopyWithImpl<_PhoneCodeSent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneCodeSent&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.message, message) || other.message == message)&&(identical(other.isBusy, isBusy) || other.isBusy == isBusy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile,counts,message,isBusy);
}

@override
String toString() {
    return 'ProfileState.phoneCodeSent(profile: $profile, counts: $counts, message: $message, isBusy: $isBusy)';
}


}

/// @nodoc
abstract mixin class _$PhoneCodeSentCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$PhoneCodeSentCopyWith(_PhoneCodeSent value, $Res Function(_PhoneCodeSent) _then) = __$PhoneCodeSentCopyWithImpl;
@useResult
$Res call({
 Profile profile, ProfileCounts counts, String message, bool isBusy
});


$ProfileCopyWith<$Res> get profile;$ProfileCountsCopyWith<$Res> get counts;

}
/// @nodoc
class __$PhoneCodeSentCopyWithImpl<$Res>
    implements _$PhoneCodeSentCopyWith<$Res> {
  __$PhoneCodeSentCopyWithImpl(this._self, this._then);

  final _PhoneCodeSent _self;
  final $Res Function(_PhoneCodeSent) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,Object? counts = null,Object? message = null,Object? isBusy = null,}) {
  return _then(_PhoneCodeSent(
null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile,null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ProfileCounts,null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,isBusy: null == isBusy ? _self.isBusy : isBusy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res> get profile {
  
  return $ProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCountsCopyWith<$Res> get counts {
  
  return $ProfileCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

/// @nodoc


class _PhoneUpdated implements ProfileState {
  const _PhoneUpdated(this.profile, this.counts, this.message);
  

 final  Profile profile;
 final  ProfileCounts counts;
 final  String message;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneUpdatedCopyWith<_PhoneUpdated> get copyWith => __$PhoneUpdatedCopyWithImpl<_PhoneUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneUpdated&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile,counts,message);
}

@override
String toString() {
    return 'ProfileState.phoneUpdated(profile: $profile, counts: $counts, message: $message)';
}


}

/// @nodoc
abstract mixin class _$PhoneUpdatedCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$PhoneUpdatedCopyWith(_PhoneUpdated value, $Res Function(_PhoneUpdated) _then) = __$PhoneUpdatedCopyWithImpl;
@useResult
$Res call({
 Profile profile, ProfileCounts counts, String message
});


$ProfileCopyWith<$Res> get profile;$ProfileCountsCopyWith<$Res> get counts;

}
/// @nodoc
class __$PhoneUpdatedCopyWithImpl<$Res>
    implements _$PhoneUpdatedCopyWith<$Res> {
  __$PhoneUpdatedCopyWithImpl(this._self, this._then);

  final _PhoneUpdated _self;
  final $Res Function(_PhoneUpdated) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,Object? counts = null,Object? message = null,}) {
  return _then(_PhoneUpdated(
null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile,null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ProfileCounts,null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res> get profile {
  
  return $ProfileCopyWith<$Res>(_self.profile, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCountsCopyWith<$Res> get counts {
  
  return $ProfileCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

/// @nodoc


class _Error implements ProfileState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'ProfileState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
