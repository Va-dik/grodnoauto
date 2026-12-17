// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NavigationModel {

 int get currentPage;
/// Create a copy of NavigationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavigationModelCopyWith<NavigationModel> get copyWith => _$NavigationModelCopyWithImpl<NavigationModel>(this as NavigationModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NavigationModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationModel&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage));
}


@override
int get hashCode {
  final _this = this as NavigationModel;
  return Object.hash(runtimeType,_this.currentPage);
}

@override
String toString() {
  final _this = this as NavigationModel;
  return 'NavigationModel(currentPage: ${_this.currentPage})';
}


}

/// @nodoc
abstract mixin class $NavigationModelCopyWith<$Res>  {
  factory $NavigationModelCopyWith(NavigationModel value, $Res Function(NavigationModel) _then) = _$NavigationModelCopyWithImpl;
@useResult
$Res call({
 int currentPage
});




}
/// @nodoc
class _$NavigationModelCopyWithImpl<$Res>
    implements $NavigationModelCopyWith<$Res> {
  _$NavigationModelCopyWithImpl(this._self, this._then);

  final NavigationModel _self;
  final $Res Function(NavigationModel) _then;

/// Create a copy of NavigationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = null,}) {
  return _then(NavigationModel(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NavigationModel].
extension NavigationModelPatterns on NavigationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavigationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavigationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavigationModel value)  $default,){
final _that = this;
switch (_that) {
case _NavigationModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavigationModel value)?  $default,){
final _that = this;
switch (_that) {
case _NavigationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavigationModel() when $default != null:
return $default(_that.currentPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentPage)  $default,) {final _that = this;
switch (_that) {
case _NavigationModel():
return $default(_that.currentPage);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentPage)?  $default,) {final _that = this;
switch (_that) {
case _NavigationModel() when $default != null:
return $default(_that.currentPage);case _:
  return null;

}
}

}

/// @nodoc


class _NavigationModel implements NavigationModel {
  const _NavigationModel({this.currentPage = 0});
  

@override@JsonKey() final  int currentPage;

/// Create a copy of NavigationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigationModelCopyWith<_NavigationModel> get copyWith => __$NavigationModelCopyWithImpl<_NavigationModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigationModel&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,currentPage);
}

@override
String toString() {
    return 'NavigationModel(currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class _$NavigationModelCopyWith<$Res> implements $NavigationModelCopyWith<$Res> {
  factory _$NavigationModelCopyWith(_NavigationModel value, $Res Function(_NavigationModel) _then) = __$NavigationModelCopyWithImpl;
@override @useResult
$Res call({
 int currentPage
});




}
/// @nodoc
class __$NavigationModelCopyWithImpl<$Res>
    implements _$NavigationModelCopyWith<$Res> {
  __$NavigationModelCopyWithImpl(this._self, this._then);

  final _NavigationModel _self;
  final $Res Function(_NavigationModel) _then;

/// Create a copy of NavigationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = null,}) {
  return _then(_NavigationModel(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
