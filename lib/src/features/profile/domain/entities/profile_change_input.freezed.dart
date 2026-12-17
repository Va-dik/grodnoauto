// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_change_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileChangeInput {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileChangeInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileChangeInput()';
}


}

/// @nodoc
class $ProfileChangeInputCopyWith<$Res>  {
$ProfileChangeInputCopyWith(ProfileChangeInput _, $Res Function(ProfileChangeInput) __);
}


/// Adds pattern-matching-related methods to [ProfileChangeInput].
extension ProfileChangeInputPatterns on ProfileChangeInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NameChange value)?  name,TResult Function( _MiddleNameChange value)?  middleName,TResult Function( _EmailChange value)?  email,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NameChange() when name != null:
return name(_that);case _MiddleNameChange() when middleName != null:
return middleName(_that);case _EmailChange() when email != null:
return email(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NameChange value)  name,required TResult Function( _MiddleNameChange value)  middleName,required TResult Function( _EmailChange value)  email,}){
final _that = this;
switch (_that) {
case _NameChange():
return name(_that);case _MiddleNameChange():
return middleName(_that);case _EmailChange():
return email(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NameChange value)?  name,TResult? Function( _MiddleNameChange value)?  middleName,TResult? Function( _EmailChange value)?  email,}){
final _that = this;
switch (_that) {
case _NameChange() when name != null:
return name(_that);case _MiddleNameChange() when middleName != null:
return middleName(_that);case _EmailChange() when email != null:
return email(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String firstName,  String lastName,  String? middleName)?  name,TResult Function( String? middleName)?  middleName,TResult Function( String email)?  email,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NameChange() when name != null:
return name(_that.firstName,_that.lastName,_that.middleName);case _MiddleNameChange() when middleName != null:
return middleName(_that.middleName);case _EmailChange() when email != null:
return email(_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String firstName,  String lastName,  String? middleName)  name,required TResult Function( String? middleName)  middleName,required TResult Function( String email)  email,}) {final _that = this;
switch (_that) {
case _NameChange():
return name(_that.firstName,_that.lastName,_that.middleName);case _MiddleNameChange():
return middleName(_that.middleName);case _EmailChange():
return email(_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String firstName,  String lastName,  String? middleName)?  name,TResult? Function( String? middleName)?  middleName,TResult? Function( String email)?  email,}) {final _that = this;
switch (_that) {
case _NameChange() when name != null:
return name(_that.firstName,_that.lastName,_that.middleName);case _MiddleNameChange() when middleName != null:
return middleName(_that.middleName);case _EmailChange() when email != null:
return email(_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _NameChange implements ProfileChangeInput {
  const _NameChange({required this.firstName, required this.lastName, this.middleName});
  

 final  String firstName;
 final  String lastName;
 final  String? middleName;

/// Create a copy of ProfileChangeInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NameChangeCopyWith<_NameChange> get copyWith => __$NameChangeCopyWithImpl<_NameChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NameChange&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.middleName, middleName) || other.middleName == middleName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,firstName,lastName,middleName);
}

@override
String toString() {
    return 'ProfileChangeInput.name(firstName: $firstName, lastName: $lastName, middleName: $middleName)';
}


}

/// @nodoc
abstract mixin class _$NameChangeCopyWith<$Res> implements $ProfileChangeInputCopyWith<$Res> {
  factory _$NameChangeCopyWith(_NameChange value, $Res Function(_NameChange) _then) = __$NameChangeCopyWithImpl;
@useResult
$Res call({
 String firstName, String lastName, String? middleName
});




}
/// @nodoc
class __$NameChangeCopyWithImpl<$Res>
    implements _$NameChangeCopyWith<$Res> {
  __$NameChangeCopyWithImpl(this._self, this._then);

  final _NameChange _self;
  final $Res Function(_NameChange) _then;

/// Create a copy of ProfileChangeInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? firstName = null,Object? lastName = null,Object? middleName = freezed,}) {
  return _then(_NameChange(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _MiddleNameChange implements ProfileChangeInput {
  const _MiddleNameChange({this.middleName});
  

 final  String? middleName;

/// Create a copy of ProfileChangeInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MiddleNameChangeCopyWith<_MiddleNameChange> get copyWith => __$MiddleNameChangeCopyWithImpl<_MiddleNameChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MiddleNameChange&&(identical(other.middleName, middleName) || other.middleName == middleName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,middleName);
}

@override
String toString() {
    return 'ProfileChangeInput.middleName(middleName: $middleName)';
}


}

/// @nodoc
abstract mixin class _$MiddleNameChangeCopyWith<$Res> implements $ProfileChangeInputCopyWith<$Res> {
  factory _$MiddleNameChangeCopyWith(_MiddleNameChange value, $Res Function(_MiddleNameChange) _then) = __$MiddleNameChangeCopyWithImpl;
@useResult
$Res call({
 String? middleName
});




}
/// @nodoc
class __$MiddleNameChangeCopyWithImpl<$Res>
    implements _$MiddleNameChangeCopyWith<$Res> {
  __$MiddleNameChangeCopyWithImpl(this._self, this._then);

  final _MiddleNameChange _self;
  final $Res Function(_MiddleNameChange) _then;

/// Create a copy of ProfileChangeInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? middleName = freezed,}) {
  return _then(_MiddleNameChange(
middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _EmailChange implements ProfileChangeInput {
  const _EmailChange({required this.email});
  

 final  String email;

/// Create a copy of ProfileChangeInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailChangeCopyWith<_EmailChange> get copyWith => __$EmailChangeCopyWithImpl<_EmailChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailChange&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'ProfileChangeInput.email(email: $email)';
}


}

/// @nodoc
abstract mixin class _$EmailChangeCopyWith<$Res> implements $ProfileChangeInputCopyWith<$Res> {
  factory _$EmailChangeCopyWith(_EmailChange value, $Res Function(_EmailChange) _then) = __$EmailChangeCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$EmailChangeCopyWithImpl<$Res>
    implements _$EmailChangeCopyWith<$Res> {
  __$EmailChangeCopyWithImpl(this._self, this._then);

  final _EmailChange _self;
  final $Res Function(_EmailChange) _then;

/// Create a copy of ProfileChangeInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_EmailChange(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
