// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sms_auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SmsAuthEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SmsAuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthEvent()';
}


}

/// @nodoc
class $SmsAuthEventCopyWith<$Res>  {
$SmsAuthEventCopyWith(SmsAuthEvent _, $Res Function(SmsAuthEvent) __);
}


/// Adds pattern-matching-related methods to [SmsAuthEvent].
extension SmsAuthEventPatterns on SmsAuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CheckAuth value)?  checkAuth,TResult Function( _ShowLogin value)?  showLogin,TResult Function( _ShowRegistration value)?  showRegistration,TResult Function( _RequestLoginCode value)?  requestLoginCode,TResult Function( _RequestRegistrationCode value)?  requestRegistrationCode,TResult Function( _VerifyLogin value)?  verifyLogin,TResult Function( _VerifyRegistration value)?  verifyRegistration,TResult Function( _ResendCode value)?  resendCode,TResult Function( _Logout value)?  logout,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckAuth() when checkAuth != null:
return checkAuth(_that);case _ShowLogin() when showLogin != null:
return showLogin(_that);case _ShowRegistration() when showRegistration != null:
return showRegistration(_that);case _RequestLoginCode() when requestLoginCode != null:
return requestLoginCode(_that);case _RequestRegistrationCode() when requestRegistrationCode != null:
return requestRegistrationCode(_that);case _VerifyLogin() when verifyLogin != null:
return verifyLogin(_that);case _VerifyRegistration() when verifyRegistration != null:
return verifyRegistration(_that);case _ResendCode() when resendCode != null:
return resendCode(_that);case _Logout() when logout != null:
return logout(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CheckAuth value)  checkAuth,required TResult Function( _ShowLogin value)  showLogin,required TResult Function( _ShowRegistration value)  showRegistration,required TResult Function( _RequestLoginCode value)  requestLoginCode,required TResult Function( _RequestRegistrationCode value)  requestRegistrationCode,required TResult Function( _VerifyLogin value)  verifyLogin,required TResult Function( _VerifyRegistration value)  verifyRegistration,required TResult Function( _ResendCode value)  resendCode,required TResult Function( _Logout value)  logout,}){
final _that = this;
switch (_that) {
case _CheckAuth():
return checkAuth(_that);case _ShowLogin():
return showLogin(_that);case _ShowRegistration():
return showRegistration(_that);case _RequestLoginCode():
return requestLoginCode(_that);case _RequestRegistrationCode():
return requestRegistrationCode(_that);case _VerifyLogin():
return verifyLogin(_that);case _VerifyRegistration():
return verifyRegistration(_that);case _ResendCode():
return resendCode(_that);case _Logout():
return logout(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CheckAuth value)?  checkAuth,TResult? Function( _ShowLogin value)?  showLogin,TResult? Function( _ShowRegistration value)?  showRegistration,TResult? Function( _RequestLoginCode value)?  requestLoginCode,TResult? Function( _RequestRegistrationCode value)?  requestRegistrationCode,TResult? Function( _VerifyLogin value)?  verifyLogin,TResult? Function( _VerifyRegistration value)?  verifyRegistration,TResult? Function( _ResendCode value)?  resendCode,TResult? Function( _Logout value)?  logout,}){
final _that = this;
switch (_that) {
case _CheckAuth() when checkAuth != null:
return checkAuth(_that);case _ShowLogin() when showLogin != null:
return showLogin(_that);case _ShowRegistration() when showRegistration != null:
return showRegistration(_that);case _RequestLoginCode() when requestLoginCode != null:
return requestLoginCode(_that);case _RequestRegistrationCode() when requestRegistrationCode != null:
return requestRegistrationCode(_that);case _VerifyLogin() when verifyLogin != null:
return verifyLogin(_that);case _VerifyRegistration() when verifyRegistration != null:
return verifyRegistration(_that);case _ResendCode() when resendCode != null:
return resendCode(_that);case _Logout() when logout != null:
return logout(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  checkAuth,TResult Function()?  showLogin,TResult Function()?  showRegistration,TResult Function( String phone)?  requestLoginCode,TResult Function( RegisterRequestDto request)?  requestRegistrationCode,TResult Function( VerifyCodeRequestDto request)?  verifyLogin,TResult Function( VerifyCodeRequestDto request)?  verifyRegistration,TResult Function( ResendCodeRequestDto request)?  resendCode,TResult Function()?  logout,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckAuth() when checkAuth != null:
return checkAuth();case _ShowLogin() when showLogin != null:
return showLogin();case _ShowRegistration() when showRegistration != null:
return showRegistration();case _RequestLoginCode() when requestLoginCode != null:
return requestLoginCode(_that.phone);case _RequestRegistrationCode() when requestRegistrationCode != null:
return requestRegistrationCode(_that.request);case _VerifyLogin() when verifyLogin != null:
return verifyLogin(_that.request);case _VerifyRegistration() when verifyRegistration != null:
return verifyRegistration(_that.request);case _ResendCode() when resendCode != null:
return resendCode(_that.request);case _Logout() when logout != null:
return logout();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  checkAuth,required TResult Function()  showLogin,required TResult Function()  showRegistration,required TResult Function( String phone)  requestLoginCode,required TResult Function( RegisterRequestDto request)  requestRegistrationCode,required TResult Function( VerifyCodeRequestDto request)  verifyLogin,required TResult Function( VerifyCodeRequestDto request)  verifyRegistration,required TResult Function( ResendCodeRequestDto request)  resendCode,required TResult Function()  logout,}) {final _that = this;
switch (_that) {
case _CheckAuth():
return checkAuth();case _ShowLogin():
return showLogin();case _ShowRegistration():
return showRegistration();case _RequestLoginCode():
return requestLoginCode(_that.phone);case _RequestRegistrationCode():
return requestRegistrationCode(_that.request);case _VerifyLogin():
return verifyLogin(_that.request);case _VerifyRegistration():
return verifyRegistration(_that.request);case _ResendCode():
return resendCode(_that.request);case _Logout():
return logout();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  checkAuth,TResult? Function()?  showLogin,TResult? Function()?  showRegistration,TResult? Function( String phone)?  requestLoginCode,TResult? Function( RegisterRequestDto request)?  requestRegistrationCode,TResult? Function( VerifyCodeRequestDto request)?  verifyLogin,TResult? Function( VerifyCodeRequestDto request)?  verifyRegistration,TResult? Function( ResendCodeRequestDto request)?  resendCode,TResult? Function()?  logout,}) {final _that = this;
switch (_that) {
case _CheckAuth() when checkAuth != null:
return checkAuth();case _ShowLogin() when showLogin != null:
return showLogin();case _ShowRegistration() when showRegistration != null:
return showRegistration();case _RequestLoginCode() when requestLoginCode != null:
return requestLoginCode(_that.phone);case _RequestRegistrationCode() when requestRegistrationCode != null:
return requestRegistrationCode(_that.request);case _VerifyLogin() when verifyLogin != null:
return verifyLogin(_that.request);case _VerifyRegistration() when verifyRegistration != null:
return verifyRegistration(_that.request);case _ResendCode() when resendCode != null:
return resendCode(_that.request);case _Logout() when logout != null:
return logout();case _:
  return null;

}
}

}

/// @nodoc


class _CheckAuth implements SmsAuthEvent {
  const _CheckAuth();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckAuth);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthEvent.checkAuth()';
}


}




/// @nodoc


class _ShowLogin implements SmsAuthEvent {
  const _ShowLogin();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowLogin);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthEvent.showLogin()';
}


}




/// @nodoc


class _ShowRegistration implements SmsAuthEvent {
  const _ShowRegistration();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowRegistration);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthEvent.showRegistration()';
}


}




/// @nodoc


class _RequestLoginCode implements SmsAuthEvent {
  const _RequestLoginCode({required this.phone});
  

 final  String phone;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestLoginCodeCopyWith<_RequestLoginCode> get copyWith => __$RequestLoginCodeCopyWithImpl<_RequestLoginCode>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestLoginCode&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phone);
}

@override
String toString() {
    return 'SmsAuthEvent.requestLoginCode(phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$RequestLoginCodeCopyWith<$Res> implements $SmsAuthEventCopyWith<$Res> {
  factory _$RequestLoginCodeCopyWith(_RequestLoginCode value, $Res Function(_RequestLoginCode) _then) = __$RequestLoginCodeCopyWithImpl;
@useResult
$Res call({
 String phone
});




}
/// @nodoc
class __$RequestLoginCodeCopyWithImpl<$Res>
    implements _$RequestLoginCodeCopyWith<$Res> {
  __$RequestLoginCodeCopyWithImpl(this._self, this._then);

  final _RequestLoginCode _self;
  final $Res Function(_RequestLoginCode) _then;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phone = null,}) {
  return _then(_RequestLoginCode(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RequestRegistrationCode implements SmsAuthEvent {
  const _RequestRegistrationCode({required this.request});
  

 final  RegisterRequestDto request;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestRegistrationCodeCopyWith<_RequestRegistrationCode> get copyWith => __$RequestRegistrationCodeCopyWithImpl<_RequestRegistrationCode>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestRegistrationCode&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'SmsAuthEvent.requestRegistrationCode(request: $request)';
}


}

/// @nodoc
abstract mixin class _$RequestRegistrationCodeCopyWith<$Res> implements $SmsAuthEventCopyWith<$Res> {
  factory _$RequestRegistrationCodeCopyWith(_RequestRegistrationCode value, $Res Function(_RequestRegistrationCode) _then) = __$RequestRegistrationCodeCopyWithImpl;
@useResult
$Res call({
 RegisterRequestDto request
});


$RegisterRequestDtoCopyWith<$Res> get request;

}
/// @nodoc
class __$RequestRegistrationCodeCopyWithImpl<$Res>
    implements _$RequestRegistrationCodeCopyWith<$Res> {
  __$RequestRegistrationCodeCopyWithImpl(this._self, this._then);

  final _RequestRegistrationCode _self;
  final $Res Function(_RequestRegistrationCode) _then;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_RequestRegistrationCode(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as RegisterRequestDto,
  ));
}

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegisterRequestDtoCopyWith<$Res> get request {
  
  return $RegisterRequestDtoCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}

/// @nodoc


class _VerifyLogin implements SmsAuthEvent {
  const _VerifyLogin({required this.request});
  

 final  VerifyCodeRequestDto request;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyLoginCopyWith<_VerifyLogin> get copyWith => __$VerifyLoginCopyWithImpl<_VerifyLogin>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyLogin&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'SmsAuthEvent.verifyLogin(request: $request)';
}


}

/// @nodoc
abstract mixin class _$VerifyLoginCopyWith<$Res> implements $SmsAuthEventCopyWith<$Res> {
  factory _$VerifyLoginCopyWith(_VerifyLogin value, $Res Function(_VerifyLogin) _then) = __$VerifyLoginCopyWithImpl;
@useResult
$Res call({
 VerifyCodeRequestDto request
});


$VerifyCodeRequestDtoCopyWith<$Res> get request;

}
/// @nodoc
class __$VerifyLoginCopyWithImpl<$Res>
    implements _$VerifyLoginCopyWith<$Res> {
  __$VerifyLoginCopyWithImpl(this._self, this._then);

  final _VerifyLogin _self;
  final $Res Function(_VerifyLogin) _then;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_VerifyLogin(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as VerifyCodeRequestDto,
  ));
}

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerifyCodeRequestDtoCopyWith<$Res> get request {
  
  return $VerifyCodeRequestDtoCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}

/// @nodoc


class _VerifyRegistration implements SmsAuthEvent {
  const _VerifyRegistration({required this.request});
  

 final  VerifyCodeRequestDto request;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyRegistrationCopyWith<_VerifyRegistration> get copyWith => __$VerifyRegistrationCopyWithImpl<_VerifyRegistration>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyRegistration&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'SmsAuthEvent.verifyRegistration(request: $request)';
}


}

/// @nodoc
abstract mixin class _$VerifyRegistrationCopyWith<$Res> implements $SmsAuthEventCopyWith<$Res> {
  factory _$VerifyRegistrationCopyWith(_VerifyRegistration value, $Res Function(_VerifyRegistration) _then) = __$VerifyRegistrationCopyWithImpl;
@useResult
$Res call({
 VerifyCodeRequestDto request
});


$VerifyCodeRequestDtoCopyWith<$Res> get request;

}
/// @nodoc
class __$VerifyRegistrationCopyWithImpl<$Res>
    implements _$VerifyRegistrationCopyWith<$Res> {
  __$VerifyRegistrationCopyWithImpl(this._self, this._then);

  final _VerifyRegistration _self;
  final $Res Function(_VerifyRegistration) _then;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_VerifyRegistration(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as VerifyCodeRequestDto,
  ));
}

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerifyCodeRequestDtoCopyWith<$Res> get request {
  
  return $VerifyCodeRequestDtoCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}

/// @nodoc


class _ResendCode implements SmsAuthEvent {
  const _ResendCode({required this.request});
  

 final  ResendCodeRequestDto request;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResendCodeCopyWith<_ResendCode> get copyWith => __$ResendCodeCopyWithImpl<_ResendCode>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResendCode&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'SmsAuthEvent.resendCode(request: $request)';
}


}

/// @nodoc
abstract mixin class _$ResendCodeCopyWith<$Res> implements $SmsAuthEventCopyWith<$Res> {
  factory _$ResendCodeCopyWith(_ResendCode value, $Res Function(_ResendCode) _then) = __$ResendCodeCopyWithImpl;
@useResult
$Res call({
 ResendCodeRequestDto request
});


$ResendCodeRequestDtoCopyWith<$Res> get request;

}
/// @nodoc
class __$ResendCodeCopyWithImpl<$Res>
    implements _$ResendCodeCopyWith<$Res> {
  __$ResendCodeCopyWithImpl(this._self, this._then);

  final _ResendCode _self;
  final $Res Function(_ResendCode) _then;

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_ResendCode(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as ResendCodeRequestDto,
  ));
}

/// Create a copy of SmsAuthEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResendCodeRequestDtoCopyWith<$Res> get request {
  
  return $ResendCodeRequestDtoCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}

/// @nodoc


class _Logout implements SmsAuthEvent {
  const _Logout();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Logout);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthEvent.logout()';
}


}




/// @nodoc
mixin _$SmsAuthState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SmsAuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthState()';
}


}

/// @nodoc
class $SmsAuthStateCopyWith<$Res>  {
$SmsAuthStateCopyWith(SmsAuthState _, $Res Function(SmsAuthState) __);
}


/// Adds pattern-matching-related methods to [SmsAuthState].
extension SmsAuthStatePatterns on SmsAuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Unauthenticated value)?  unauthenticated,TResult Function( _Guest value)?  guest,TResult Function( _Registration value)?  registration,TResult Function( _Loading value)?  loading,TResult Function( _CodeSent value)?  codeSent,TResult Function( _Authenticated value)?  authenticated,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unauthenticated() when unauthenticated != null:
return unauthenticated(_that);case _Guest() when guest != null:
return guest(_that);case _Registration() when registration != null:
return registration(_that);case _Loading() when loading != null:
return loading(_that);case _CodeSent() when codeSent != null:
return codeSent(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Unauthenticated value)  unauthenticated,required TResult Function( _Guest value)  guest,required TResult Function( _Registration value)  registration,required TResult Function( _Loading value)  loading,required TResult Function( _CodeSent value)  codeSent,required TResult Function( _Authenticated value)  authenticated,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Unauthenticated():
return unauthenticated(_that);case _Guest():
return guest(_that);case _Registration():
return registration(_that);case _Loading():
return loading(_that);case _CodeSent():
return codeSent(_that);case _Authenticated():
return authenticated(_that);case _Failure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Unauthenticated value)?  unauthenticated,TResult? Function( _Guest value)?  guest,TResult? Function( _Registration value)?  registration,TResult? Function( _Loading value)?  loading,TResult? Function( _CodeSent value)?  codeSent,TResult? Function( _Authenticated value)?  authenticated,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Unauthenticated() when unauthenticated != null:
return unauthenticated(_that);case _Guest() when guest != null:
return guest(_that);case _Registration() when registration != null:
return registration(_that);case _Loading() when loading != null:
return loading(_that);case _CodeSent() when codeSent != null:
return codeSent(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unauthenticated,TResult Function()?  guest,TResult Function()?  registration,TResult Function()?  loading,TResult Function( String phone,  bool isRegistration)?  codeSent,TResult Function( UserEntity user)?  authenticated,TResult Function( String message,  bool isRegistration,  String? phone)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unauthenticated() when unauthenticated != null:
return unauthenticated();case _Guest() when guest != null:
return guest();case _Registration() when registration != null:
return registration();case _Loading() when loading != null:
return loading();case _CodeSent() when codeSent != null:
return codeSent(_that.phone,_that.isRegistration);case _Authenticated() when authenticated != null:
return authenticated(_that.user);case _Failure() when failure != null:
return failure(_that.message,_that.isRegistration,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unauthenticated,required TResult Function()  guest,required TResult Function()  registration,required TResult Function()  loading,required TResult Function( String phone,  bool isRegistration)  codeSent,required TResult Function( UserEntity user)  authenticated,required TResult Function( String message,  bool isRegistration,  String? phone)  failure,}) {final _that = this;
switch (_that) {
case _Unauthenticated():
return unauthenticated();case _Guest():
return guest();case _Registration():
return registration();case _Loading():
return loading();case _CodeSent():
return codeSent(_that.phone,_that.isRegistration);case _Authenticated():
return authenticated(_that.user);case _Failure():
return failure(_that.message,_that.isRegistration,_that.phone);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unauthenticated,TResult? Function()?  guest,TResult? Function()?  registration,TResult? Function()?  loading,TResult? Function( String phone,  bool isRegistration)?  codeSent,TResult? Function( UserEntity user)?  authenticated,TResult? Function( String message,  bool isRegistration,  String? phone)?  failure,}) {final _that = this;
switch (_that) {
case _Unauthenticated() when unauthenticated != null:
return unauthenticated();case _Guest() when guest != null:
return guest();case _Registration() when registration != null:
return registration();case _Loading() when loading != null:
return loading();case _CodeSent() when codeSent != null:
return codeSent(_that.phone,_that.isRegistration);case _Authenticated() when authenticated != null:
return authenticated(_that.user);case _Failure() when failure != null:
return failure(_that.message,_that.isRegistration,_that.phone);case _:
  return null;

}
}

}

/// @nodoc


class _Unauthenticated implements SmsAuthState {
  const _Unauthenticated();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unauthenticated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthState.unauthenticated()';
}


}




/// @nodoc


class _Guest implements SmsAuthState {
  const _Guest();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Guest);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthState.guest()';
}


}




/// @nodoc


class _Registration implements SmsAuthState {
  const _Registration();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Registration);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthState.registration()';
}


}




/// @nodoc


class _Loading implements SmsAuthState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SmsAuthState.loading()';
}


}




/// @nodoc


class _CodeSent implements SmsAuthState {
  const _CodeSent({required this.phone, required this.isRegistration});
  

 final  String phone;
 final  bool isRegistration;

/// Create a copy of SmsAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CodeSentCopyWith<_CodeSent> get copyWith => __$CodeSentCopyWithImpl<_CodeSent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CodeSent&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.isRegistration, isRegistration) || other.isRegistration == isRegistration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phone,isRegistration);
}

@override
String toString() {
    return 'SmsAuthState.codeSent(phone: $phone, isRegistration: $isRegistration)';
}


}

/// @nodoc
abstract mixin class _$CodeSentCopyWith<$Res> implements $SmsAuthStateCopyWith<$Res> {
  factory _$CodeSentCopyWith(_CodeSent value, $Res Function(_CodeSent) _then) = __$CodeSentCopyWithImpl;
@useResult
$Res call({
 String phone, bool isRegistration
});




}
/// @nodoc
class __$CodeSentCopyWithImpl<$Res>
    implements _$CodeSentCopyWith<$Res> {
  __$CodeSentCopyWithImpl(this._self, this._then);

  final _CodeSent _self;
  final $Res Function(_CodeSent) _then;

/// Create a copy of SmsAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? isRegistration = null,}) {
  return _then(_CodeSent(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,isRegistration: null == isRegistration ? _self.isRegistration : isRegistration // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Authenticated implements SmsAuthState {
  const _Authenticated({required this.user});
  

 final  UserEntity user;

/// Create a copy of SmsAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatedCopyWith<_Authenticated> get copyWith => __$AuthenticatedCopyWithImpl<_Authenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Authenticated&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString() {
    return 'SmsAuthState.authenticated(user: $user)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatedCopyWith<$Res> implements $SmsAuthStateCopyWith<$Res> {
  factory _$AuthenticatedCopyWith(_Authenticated value, $Res Function(_Authenticated) _then) = __$AuthenticatedCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});


$UserEntityCopyWith<$Res> get user;

}
/// @nodoc
class __$AuthenticatedCopyWithImpl<$Res>
    implements _$AuthenticatedCopyWith<$Res> {
  __$AuthenticatedCopyWithImpl(this._self, this._then);

  final _Authenticated _self;
  final $Res Function(_Authenticated) _then;

/// Create a copy of SmsAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_Authenticated(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}

/// Create a copy of SmsAuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get user {
  
  return $UserEntityCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class _Failure implements SmsAuthState {
  const _Failure({required this.message, this.isRegistration = false, this.phone});
  

 final  String message;
@JsonKey() final  bool isRegistration;
 final  String? phone;

/// Create a copy of SmsAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.message, message) || other.message == message)&&(identical(other.isRegistration, isRegistration) || other.isRegistration == isRegistration)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,isRegistration,phone);
}

@override
String toString() {
    return 'SmsAuthState.failure(message: $message, isRegistration: $isRegistration, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $SmsAuthStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String message, bool isRegistration, String? phone
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of SmsAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? isRegistration = null,Object? phone = freezed,}) {
  return _then(_Failure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,isRegistration: null == isRegistration ? _self.isRegistration : isRegistration // ignore: cast_nullable_to_non_nullable
as bool,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
