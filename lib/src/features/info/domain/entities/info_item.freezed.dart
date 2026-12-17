// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'info_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InfoItem {

 int get id; String get name; String get slug; InfoItemType get type; String? get description; String? get shortDescription; String? get image; String? get constructorPageLink; DateTime? get createdAt;
/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoItemCopyWith<InfoItem> get copyWith => _$InfoItemCopyWithImpl<InfoItem>(this as InfoItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InfoItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.constructorPageLink, _this.constructorPageLink) || other.constructorPageLink == _this.constructorPageLink)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as InfoItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.type,_this.description,_this.shortDescription,_this.image,_this.constructorPageLink,_this.createdAt);
}

@override
String toString() {
  final _this = this as InfoItem;
  return 'InfoItem(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, type: ${_this.type}, description: ${_this.description}, shortDescription: ${_this.shortDescription}, image: ${_this.image}, constructorPageLink: ${_this.constructorPageLink}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InfoItemCopyWith<$Res>  {
  factory $InfoItemCopyWith(InfoItem value, $Res Function(InfoItem) _then) = _$InfoItemCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug, InfoItemType type, String? description, String? shortDescription, String? image, String? constructorPageLink, DateTime? createdAt
});




}
/// @nodoc
class _$InfoItemCopyWithImpl<$Res>
    implements $InfoItemCopyWith<$Res> {
  _$InfoItemCopyWithImpl(this._self, this._then);

  final InfoItem _self;
  final $Res Function(InfoItem) _then;

/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? type = null,Object? description = freezed,Object? shortDescription = freezed,Object? image = freezed,Object? constructorPageLink = freezed,Object? createdAt = freezed,}) {
  return _then(InfoItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as InfoItemType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,constructorPageLink: freezed == constructorPageLink ? _self.constructorPageLink : constructorPageLink // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [InfoItem].
extension InfoItemPatterns on InfoItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfoItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfoItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfoItem value)  $default,){
final _that = this;
switch (_that) {
case _InfoItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfoItem value)?  $default,){
final _that = this;
switch (_that) {
case _InfoItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  InfoItemType type,  String? description,  String? shortDescription,  String? image,  String? constructorPageLink,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfoItem() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.type,_that.description,_that.shortDescription,_that.image,_that.constructorPageLink,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  InfoItemType type,  String? description,  String? shortDescription,  String? image,  String? constructorPageLink,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _InfoItem():
return $default(_that.id,_that.name,_that.slug,_that.type,_that.description,_that.shortDescription,_that.image,_that.constructorPageLink,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug,  InfoItemType type,  String? description,  String? shortDescription,  String? image,  String? constructorPageLink,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InfoItem() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.type,_that.description,_that.shortDescription,_that.image,_that.constructorPageLink,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _InfoItem extends InfoItem {
  const _InfoItem({required this.id, required this.name, required this.slug, required this.type, this.description, this.shortDescription, this.image, this.constructorPageLink, this.createdAt}): super._();
  

@override final  int id;
@override final  String name;
@override final  String slug;
@override final  InfoItemType type;
@override final  String? description;
@override final  String? shortDescription;
@override final  String? image;
@override final  String? constructorPageLink;
@override final  DateTime? createdAt;

/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoItemCopyWith<_InfoItem> get copyWith => __$InfoItemCopyWithImpl<_InfoItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.image, image) || other.image == image)&&(identical(other.constructorPageLink, constructorPageLink) || other.constructorPageLink == constructorPageLink)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,type,description,shortDescription,image,constructorPageLink,createdAt);
}

@override
String toString() {
    return 'InfoItem(id: $id, name: $name, slug: $slug, type: $type, description: $description, shortDescription: $shortDescription, image: $image, constructorPageLink: $constructorPageLink, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InfoItemCopyWith<$Res> implements $InfoItemCopyWith<$Res> {
  factory _$InfoItemCopyWith(_InfoItem value, $Res Function(_InfoItem) _then) = __$InfoItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug, InfoItemType type, String? description, String? shortDescription, String? image, String? constructorPageLink, DateTime? createdAt
});




}
/// @nodoc
class __$InfoItemCopyWithImpl<$Res>
    implements _$InfoItemCopyWith<$Res> {
  __$InfoItemCopyWithImpl(this._self, this._then);

  final _InfoItem _self;
  final $Res Function(_InfoItem) _then;

/// Create a copy of InfoItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? type = null,Object? description = freezed,Object? shortDescription = freezed,Object? image = freezed,Object? constructorPageLink = freezed,Object? createdAt = freezed,}) {
  return _then(_InfoItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as InfoItemType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,constructorPageLink: freezed == constructorPageLink ? _self.constructorPageLink : constructorPageLink // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
