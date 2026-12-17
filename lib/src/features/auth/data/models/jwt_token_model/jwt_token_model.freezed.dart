// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jwt_token_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JwtTokenModel {

 String get accessToken; int get expiresIn;
/// Create a copy of JwtTokenModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JwtTokenModelCopyWith<JwtTokenModel> get copyWith => _$JwtTokenModelCopyWithImpl<JwtTokenModel>(this as JwtTokenModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JwtTokenModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JwtTokenModel&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.expiresIn, _this.expiresIn) || other.expiresIn == _this.expiresIn));
}


@override
int get hashCode {
  final _this = this as JwtTokenModel;
  return Object.hash(runtimeType,_this.accessToken,_this.expiresIn);
}

@override
String toString() {
  final _this = this as JwtTokenModel;
  return 'JwtTokenModel(accessToken: ${_this.accessToken}, expiresIn: ${_this.expiresIn})';
}


}

/// @nodoc
abstract mixin class $JwtTokenModelCopyWith<$Res>  {
  factory $JwtTokenModelCopyWith(JwtTokenModel value, $Res Function(JwtTokenModel) _then) = _$JwtTokenModelCopyWithImpl;
@useResult
$Res call({
 String accessToken, int expiresIn
});




}
/// @nodoc
class _$JwtTokenModelCopyWithImpl<$Res>
    implements $JwtTokenModelCopyWith<$Res> {
  _$JwtTokenModelCopyWithImpl(this._self, this._then);

  final JwtTokenModel _self;
  final $Res Function(JwtTokenModel) _then;

/// Create a copy of JwtTokenModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? expiresIn = null,}) {
  return _then(JwtTokenModel(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [JwtTokenModel].
extension JwtTokenModelPatterns on JwtTokenModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JwtTokenModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JwtTokenModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JwtTokenModel value)  $default,){
final _that = this;
switch (_that) {
case _JwtTokenModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JwtTokenModel value)?  $default,){
final _that = this;
switch (_that) {
case _JwtTokenModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  int expiresIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JwtTokenModel() when $default != null:
return $default(_that.accessToken,_that.expiresIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  int expiresIn)  $default,) {final _that = this;
switch (_that) {
case _JwtTokenModel():
return $default(_that.accessToken,_that.expiresIn);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  int expiresIn)?  $default,) {final _that = this;
switch (_that) {
case _JwtTokenModel() when $default != null:
return $default(_that.accessToken,_that.expiresIn);case _:
  return null;

}
}

}

/// @nodoc


class _JwtTokenModel extends JwtTokenModel {
  const _JwtTokenModel({required this.accessToken, this.expiresIn = 21600}): super._();
  

@override final  String accessToken;
@override@JsonKey() final  int expiresIn;

/// Create a copy of JwtTokenModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JwtTokenModelCopyWith<_JwtTokenModel> get copyWith => __$JwtTokenModelCopyWithImpl<_JwtTokenModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JwtTokenModel&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,accessToken,expiresIn);
}

@override
String toString() {
    return 'JwtTokenModel(accessToken: $accessToken, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class _$JwtTokenModelCopyWith<$Res> implements $JwtTokenModelCopyWith<$Res> {
  factory _$JwtTokenModelCopyWith(_JwtTokenModel value, $Res Function(_JwtTokenModel) _then) = __$JwtTokenModelCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, int expiresIn
});




}
/// @nodoc
class __$JwtTokenModelCopyWithImpl<$Res>
    implements _$JwtTokenModelCopyWith<$Res> {
  __$JwtTokenModelCopyWithImpl(this._self, this._then);

  final _JwtTokenModel _self;
  final $Res Function(_JwtTokenModel) _then;

/// Create a copy of JwtTokenModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? expiresIn = null,}) {
  return _then(_JwtTokenModel(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,expiresIn: null == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
