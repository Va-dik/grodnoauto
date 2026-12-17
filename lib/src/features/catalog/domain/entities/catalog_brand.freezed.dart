// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_brand.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogBrand {

 int get id; String get name; int get modelsAmount; String? get imageUrl;
/// Create a copy of CatalogBrand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogBrandCopyWith<CatalogBrand> get copyWith => _$CatalogBrandCopyWithImpl<CatalogBrand>(this as CatalogBrand, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogBrand;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogBrand&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.modelsAmount, _this.modelsAmount) || other.modelsAmount == _this.modelsAmount)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}


@override
int get hashCode {
  final _this = this as CatalogBrand;
  return Object.hash(runtimeType,_this.id,_this.name,_this.modelsAmount,_this.imageUrl);
}

@override
String toString() {
  final _this = this as CatalogBrand;
  return 'CatalogBrand(id: ${_this.id}, name: ${_this.name}, modelsAmount: ${_this.modelsAmount}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $CatalogBrandCopyWith<$Res>  {
  factory $CatalogBrandCopyWith(CatalogBrand value, $Res Function(CatalogBrand) _then) = _$CatalogBrandCopyWithImpl;
@useResult
$Res call({
 int id, String name, int modelsAmount, String? imageUrl
});




}
/// @nodoc
class _$CatalogBrandCopyWithImpl<$Res>
    implements $CatalogBrandCopyWith<$Res> {
  _$CatalogBrandCopyWithImpl(this._self, this._then);

  final CatalogBrand _self;
  final $Res Function(CatalogBrand) _then;

/// Create a copy of CatalogBrand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? modelsAmount = null,Object? imageUrl = freezed,}) {
  return _then(CatalogBrand(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,modelsAmount: null == modelsAmount ? _self.modelsAmount : modelsAmount // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogBrand].
extension CatalogBrandPatterns on CatalogBrand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogBrand value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogBrand() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogBrand value)  $default,){
final _that = this;
switch (_that) {
case _CatalogBrand():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogBrand value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogBrand() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int modelsAmount,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogBrand() when $default != null:
return $default(_that.id,_that.name,_that.modelsAmount,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int modelsAmount,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _CatalogBrand():
return $default(_that.id,_that.name,_that.modelsAmount,_that.imageUrl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int modelsAmount,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _CatalogBrand() when $default != null:
return $default(_that.id,_that.name,_that.modelsAmount,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogBrand implements CatalogBrand {
  const _CatalogBrand({required this.id, required this.name, required this.modelsAmount, this.imageUrl});
  

@override final  int id;
@override final  String name;
@override final  int modelsAmount;
@override final  String? imageUrl;

/// Create a copy of CatalogBrand
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogBrandCopyWith<_CatalogBrand> get copyWith => __$CatalogBrandCopyWithImpl<_CatalogBrand>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBrand&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.modelsAmount, modelsAmount) || other.modelsAmount == modelsAmount)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,modelsAmount,imageUrl);
}

@override
String toString() {
    return 'CatalogBrand(id: $id, name: $name, modelsAmount: $modelsAmount, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$CatalogBrandCopyWith<$Res> implements $CatalogBrandCopyWith<$Res> {
  factory _$CatalogBrandCopyWith(_CatalogBrand value, $Res Function(_CatalogBrand) _then) = __$CatalogBrandCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int modelsAmount, String? imageUrl
});




}
/// @nodoc
class __$CatalogBrandCopyWithImpl<$Res>
    implements _$CatalogBrandCopyWith<$Res> {
  __$CatalogBrandCopyWithImpl(this._self, this._then);

  final _CatalogBrand _self;
  final $Res Function(_CatalogBrand) _then;

/// Create a copy of CatalogBrand
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? modelsAmount = null,Object? imageUrl = freezed,}) {
  return _then(_CatalogBrand(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,modelsAmount: null == modelsAmount ? _self.modelsAmount : modelsAmount // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
