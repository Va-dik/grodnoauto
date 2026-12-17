// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'info_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InfoItemDto {

 int get id; String get name; String get slug; String? get description;@JsonKey(name: 'short_description') String? get shortDescription; String? get image;@JsonKey(name: 'constructor_page_link') String? get constructorPageLink;@JsonKey(name: 'created_at', fromJson: _dateTimeFromJson) DateTime? get createdAt;
/// Create a copy of InfoItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoItemDtoCopyWith<InfoItemDto> get copyWith => _$InfoItemDtoCopyWithImpl<InfoItemDto>(this as InfoItemDto, _$identity);

  /// Serializes this InfoItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfoItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoItemDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.shortDescription, _this.shortDescription) || other.shortDescription == _this.shortDescription)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.constructorPageLink, _this.constructorPageLink) || other.constructorPageLink == _this.constructorPageLink)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfoItemDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.description,_this.shortDescription,_this.image,_this.constructorPageLink,_this.createdAt);
}

@override
String toString() {
  final _this = this as InfoItemDto;
  return 'InfoItemDto(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, description: ${_this.description}, shortDescription: ${_this.shortDescription}, image: ${_this.image}, constructorPageLink: ${_this.constructorPageLink}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InfoItemDtoCopyWith<$Res>  {
  factory $InfoItemDtoCopyWith(InfoItemDto value, $Res Function(InfoItemDto) _then) = _$InfoItemDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug, String? description,@JsonKey(name: 'short_description') String? shortDescription, String? image,@JsonKey(name: 'constructor_page_link') String? constructorPageLink,@JsonKey(name: 'created_at', fromJson: _dateTimeFromJson) DateTime? createdAt
});




}
/// @nodoc
class _$InfoItemDtoCopyWithImpl<$Res>
    implements $InfoItemDtoCopyWith<$Res> {
  _$InfoItemDtoCopyWithImpl(this._self, this._then);

  final InfoItemDto _self;
  final $Res Function(InfoItemDto) _then;

/// Create a copy of InfoItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? description = freezed,Object? shortDescription = freezed,Object? image = freezed,Object? constructorPageLink = freezed,Object? createdAt = freezed,}) {
  return _then(InfoItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,constructorPageLink: freezed == constructorPageLink ? _self.constructorPageLink : constructorPageLink // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [InfoItemDto].
extension InfoItemDtoPatterns on InfoItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfoItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfoItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfoItemDto value)  $default,){
final _that = this;
switch (_that) {
case _InfoItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfoItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _InfoItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? description, @JsonKey(name: 'short_description')  String? shortDescription,  String? image, @JsonKey(name: 'constructor_page_link')  String? constructorPageLink, @JsonKey(name: 'created_at', fromJson: _dateTimeFromJson)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfoItemDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.description,_that.shortDescription,_that.image,_that.constructorPageLink,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? description, @JsonKey(name: 'short_description')  String? shortDescription,  String? image, @JsonKey(name: 'constructor_page_link')  String? constructorPageLink, @JsonKey(name: 'created_at', fromJson: _dateTimeFromJson)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _InfoItemDto():
return $default(_that.id,_that.name,_that.slug,_that.description,_that.shortDescription,_that.image,_that.constructorPageLink,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug,  String? description, @JsonKey(name: 'short_description')  String? shortDescription,  String? image, @JsonKey(name: 'constructor_page_link')  String? constructorPageLink, @JsonKey(name: 'created_at', fromJson: _dateTimeFromJson)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InfoItemDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.description,_that.shortDescription,_that.image,_that.constructorPageLink,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfoItemDto implements InfoItemDto {
  const _InfoItemDto({required this.id, required this.name, required this.slug, this.description, @JsonKey(name: 'short_description') this.shortDescription, this.image, @JsonKey(name: 'constructor_page_link') this.constructorPageLink, @JsonKey(name: 'created_at', fromJson: _dateTimeFromJson) this.createdAt});
  factory _InfoItemDto.fromJson(Map<String, dynamic> json) => _$InfoItemDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String slug;
@override final  String? description;
@override@JsonKey(name: 'short_description') final  String? shortDescription;
@override final  String? image;
@override@JsonKey(name: 'constructor_page_link') final  String? constructorPageLink;
@override@JsonKey(name: 'created_at', fromJson: _dateTimeFromJson) final  DateTime? createdAt;

/// Create a copy of InfoItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoItemDtoCopyWith<_InfoItemDto> get copyWith => __$InfoItemDtoCopyWithImpl<_InfoItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfoItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.description, description) || other.description == description)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.image, image) || other.image == image)&&(identical(other.constructorPageLink, constructorPageLink) || other.constructorPageLink == constructorPageLink)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,description,shortDescription,image,constructorPageLink,createdAt);
}

@override
String toString() {
    return 'InfoItemDto(id: $id, name: $name, slug: $slug, description: $description, shortDescription: $shortDescription, image: $image, constructorPageLink: $constructorPageLink, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InfoItemDtoCopyWith<$Res> implements $InfoItemDtoCopyWith<$Res> {
  factory _$InfoItemDtoCopyWith(_InfoItemDto value, $Res Function(_InfoItemDto) _then) = __$InfoItemDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug, String? description,@JsonKey(name: 'short_description') String? shortDescription, String? image,@JsonKey(name: 'constructor_page_link') String? constructorPageLink,@JsonKey(name: 'created_at', fromJson: _dateTimeFromJson) DateTime? createdAt
});




}
/// @nodoc
class __$InfoItemDtoCopyWithImpl<$Res>
    implements _$InfoItemDtoCopyWith<$Res> {
  __$InfoItemDtoCopyWithImpl(this._self, this._then);

  final _InfoItemDto _self;
  final $Res Function(_InfoItemDto) _then;

/// Create a copy of InfoItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? description = freezed,Object? shortDescription = freezed,Object? image = freezed,Object? constructorPageLink = freezed,Object? createdAt = freezed,}) {
  return _then(_InfoItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,constructorPageLink: freezed == constructorPageLink ? _self.constructorPageLink : constructorPageLink // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$InfoListResponseDto {

 bool get success; InfoListDataDto? get data; String? get message;
/// Create a copy of InfoListResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoListResponseDtoCopyWith<InfoListResponseDto> get copyWith => _$InfoListResponseDtoCopyWithImpl<InfoListResponseDto>(this as InfoListResponseDto, _$identity);

  /// Serializes this InfoListResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfoListResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoListResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfoListResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data,_this.message);
}

@override
String toString() {
  final _this = this as InfoListResponseDto;
  return 'InfoListResponseDto(success: ${_this.success}, data: ${_this.data}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $InfoListResponseDtoCopyWith<$Res>  {
  factory $InfoListResponseDtoCopyWith(InfoListResponseDto value, $Res Function(InfoListResponseDto) _then) = _$InfoListResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, InfoListDataDto? data, String? message
});


$InfoListDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$InfoListResponseDtoCopyWithImpl<$Res>
    implements $InfoListResponseDtoCopyWith<$Res> {
  _$InfoListResponseDtoCopyWithImpl(this._self, this._then);

  final InfoListResponseDto _self;
  final $Res Function(InfoListResponseDto) _then;

/// Create a copy of InfoListResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(InfoListResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as InfoListDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of InfoListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoListDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $InfoListDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [InfoListResponseDto].
extension InfoListResponseDtoPatterns on InfoListResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfoListResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfoListResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfoListResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _InfoListResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfoListResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _InfoListResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  InfoListDataDto? data,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfoListResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  InfoListDataDto? data,  String? message)  $default,) {final _that = this;
switch (_that) {
case _InfoListResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  InfoListDataDto? data,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _InfoListResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfoListResponseDto implements InfoListResponseDto {
  const _InfoListResponseDto({required this.success, this.data, this.message});
  factory _InfoListResponseDto.fromJson(Map<String, dynamic> json) => _$InfoListResponseDtoFromJson(json);

@override final  bool success;
@override final  InfoListDataDto? data;
@override final  String? message;

/// Create a copy of InfoListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoListResponseDtoCopyWith<_InfoListResponseDto> get copyWith => __$InfoListResponseDtoCopyWithImpl<_InfoListResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfoListResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoListResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data,message);
}

@override
String toString() {
    return 'InfoListResponseDto(success: $success, data: $data, message: $message)';
}


}

/// @nodoc
abstract mixin class _$InfoListResponseDtoCopyWith<$Res> implements $InfoListResponseDtoCopyWith<$Res> {
  factory _$InfoListResponseDtoCopyWith(_InfoListResponseDto value, $Res Function(_InfoListResponseDto) _then) = __$InfoListResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, InfoListDataDto? data, String? message
});


@override $InfoListDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$InfoListResponseDtoCopyWithImpl<$Res>
    implements _$InfoListResponseDtoCopyWith<$Res> {
  __$InfoListResponseDtoCopyWithImpl(this._self, this._then);

  final _InfoListResponseDto _self;
  final $Res Function(_InfoListResponseDto) _then;

/// Create a copy of InfoListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(_InfoListResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as InfoListDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of InfoListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoListDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $InfoListDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$InfoListDataDto {

 List<InfoItemDto> get discounts; List<InfoItemDto> get news;
/// Create a copy of InfoListDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoListDataDtoCopyWith<InfoListDataDto> get copyWith => _$InfoListDataDtoCopyWithImpl<InfoListDataDto>(this as InfoListDataDto, _$identity);

  /// Serializes this InfoListDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfoListDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoListDataDto&&const DeepCollectionEquality().equals(other.discounts, _this.discounts)&&const DeepCollectionEquality().equals(other.news, _this.news));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfoListDataDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.discounts),const DeepCollectionEquality().hash(_this.news));
}

@override
String toString() {
  final _this = this as InfoListDataDto;
  return 'InfoListDataDto(discounts: ${_this.discounts}, news: ${_this.news})';
}


}

/// @nodoc
abstract mixin class $InfoListDataDtoCopyWith<$Res>  {
  factory $InfoListDataDtoCopyWith(InfoListDataDto value, $Res Function(InfoListDataDto) _then) = _$InfoListDataDtoCopyWithImpl;
@useResult
$Res call({
 List<InfoItemDto> discounts, List<InfoItemDto> news
});




}
/// @nodoc
class _$InfoListDataDtoCopyWithImpl<$Res>
    implements $InfoListDataDtoCopyWith<$Res> {
  _$InfoListDataDtoCopyWithImpl(this._self, this._then);

  final InfoListDataDto _self;
  final $Res Function(InfoListDataDto) _then;

/// Create a copy of InfoListDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? discounts = null,Object? news = null,}) {
  return _then(InfoListDataDto(
discounts: null == discounts ? _self.discounts : discounts // ignore: cast_nullable_to_non_nullable
as List<InfoItemDto>,news: null == news ? _self.news : news // ignore: cast_nullable_to_non_nullable
as List<InfoItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [InfoListDataDto].
extension InfoListDataDtoPatterns on InfoListDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfoListDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfoListDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfoListDataDto value)  $default,){
final _that = this;
switch (_that) {
case _InfoListDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfoListDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _InfoListDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<InfoItemDto> discounts,  List<InfoItemDto> news)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfoListDataDto() when $default != null:
return $default(_that.discounts,_that.news);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<InfoItemDto> discounts,  List<InfoItemDto> news)  $default,) {final _that = this;
switch (_that) {
case _InfoListDataDto():
return $default(_that.discounts,_that.news);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<InfoItemDto> discounts,  List<InfoItemDto> news)?  $default,) {final _that = this;
switch (_that) {
case _InfoListDataDto() when $default != null:
return $default(_that.discounts,_that.news);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfoListDataDto implements InfoListDataDto {
  const _InfoListDataDto({ List<InfoItemDto> discounts = const [],  List<InfoItemDto> news = const []}): _discounts = discounts,_news = news;
  factory _InfoListDataDto.fromJson(Map<String, dynamic> json) => _$InfoListDataDtoFromJson(json);

 final  List<InfoItemDto> _discounts;
@override@JsonKey() List<InfoItemDto> get discounts {
  if (_discounts is EqualUnmodifiableListView) return _discounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_discounts);
}

 final  List<InfoItemDto> _news;
@override@JsonKey() List<InfoItemDto> get news {
  if (_news is EqualUnmodifiableListView) return _news;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_news);
}


/// Create a copy of InfoListDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoListDataDtoCopyWith<_InfoListDataDto> get copyWith => __$InfoListDataDtoCopyWithImpl<_InfoListDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfoListDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoListDataDto&&const DeepCollectionEquality().equals(other.discounts, _discounts)&&const DeepCollectionEquality().equals(other.news, _news));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_discounts),const DeepCollectionEquality().hash(_news));
}

@override
String toString() {
    return 'InfoListDataDto(discounts: $discounts, news: $news)';
}


}

/// @nodoc
abstract mixin class _$InfoListDataDtoCopyWith<$Res> implements $InfoListDataDtoCopyWith<$Res> {
  factory _$InfoListDataDtoCopyWith(_InfoListDataDto value, $Res Function(_InfoListDataDto) _then) = __$InfoListDataDtoCopyWithImpl;
@override @useResult
$Res call({
 List<InfoItemDto> discounts, List<InfoItemDto> news
});




}
/// @nodoc
class __$InfoListDataDtoCopyWithImpl<$Res>
    implements _$InfoListDataDtoCopyWith<$Res> {
  __$InfoListDataDtoCopyWithImpl(this._self, this._then);

  final _InfoListDataDto _self;
  final $Res Function(_InfoListDataDto) _then;

/// Create a copy of InfoListDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? discounts = null,Object? news = null,}) {
  return _then(_InfoListDataDto(
discounts: null == discounts ? _self._discounts : discounts // ignore: cast_nullable_to_non_nullable
as List<InfoItemDto>,news: null == news ? _self._news : news // ignore: cast_nullable_to_non_nullable
as List<InfoItemDto>,
  ));
}


}


/// @nodoc
mixin _$InfoDetailResponseDto {

 bool get success; InfoDetailDataDto? get data; String? get message;
/// Create a copy of InfoDetailResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoDetailResponseDtoCopyWith<InfoDetailResponseDto> get copyWith => _$InfoDetailResponseDtoCopyWithImpl<InfoDetailResponseDto>(this as InfoDetailResponseDto, _$identity);

  /// Serializes this InfoDetailResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfoDetailResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoDetailResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfoDetailResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data,_this.message);
}

@override
String toString() {
  final _this = this as InfoDetailResponseDto;
  return 'InfoDetailResponseDto(success: ${_this.success}, data: ${_this.data}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $InfoDetailResponseDtoCopyWith<$Res>  {
  factory $InfoDetailResponseDtoCopyWith(InfoDetailResponseDto value, $Res Function(InfoDetailResponseDto) _then) = _$InfoDetailResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, InfoDetailDataDto? data, String? message
});


$InfoDetailDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$InfoDetailResponseDtoCopyWithImpl<$Res>
    implements $InfoDetailResponseDtoCopyWith<$Res> {
  _$InfoDetailResponseDtoCopyWithImpl(this._self, this._then);

  final InfoDetailResponseDto _self;
  final $Res Function(InfoDetailResponseDto) _then;

/// Create a copy of InfoDetailResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(InfoDetailResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as InfoDetailDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of InfoDetailResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoDetailDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $InfoDetailDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [InfoDetailResponseDto].
extension InfoDetailResponseDtoPatterns on InfoDetailResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfoDetailResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfoDetailResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfoDetailResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _InfoDetailResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfoDetailResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _InfoDetailResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  InfoDetailDataDto? data,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfoDetailResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  InfoDetailDataDto? data,  String? message)  $default,) {final _that = this;
switch (_that) {
case _InfoDetailResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  InfoDetailDataDto? data,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _InfoDetailResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfoDetailResponseDto implements InfoDetailResponseDto {
  const _InfoDetailResponseDto({required this.success, this.data, this.message});
  factory _InfoDetailResponseDto.fromJson(Map<String, dynamic> json) => _$InfoDetailResponseDtoFromJson(json);

@override final  bool success;
@override final  InfoDetailDataDto? data;
@override final  String? message;

/// Create a copy of InfoDetailResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoDetailResponseDtoCopyWith<_InfoDetailResponseDto> get copyWith => __$InfoDetailResponseDtoCopyWithImpl<_InfoDetailResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfoDetailResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoDetailResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data,message);
}

@override
String toString() {
    return 'InfoDetailResponseDto(success: $success, data: $data, message: $message)';
}


}

/// @nodoc
abstract mixin class _$InfoDetailResponseDtoCopyWith<$Res> implements $InfoDetailResponseDtoCopyWith<$Res> {
  factory _$InfoDetailResponseDtoCopyWith(_InfoDetailResponseDto value, $Res Function(_InfoDetailResponseDto) _then) = __$InfoDetailResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, InfoDetailDataDto? data, String? message
});


@override $InfoDetailDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$InfoDetailResponseDtoCopyWithImpl<$Res>
    implements _$InfoDetailResponseDtoCopyWith<$Res> {
  __$InfoDetailResponseDtoCopyWithImpl(this._self, this._then);

  final _InfoDetailResponseDto _self;
  final $Res Function(_InfoDetailResponseDto) _then;

/// Create a copy of InfoDetailResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(_InfoDetailResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as InfoDetailDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of InfoDetailResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoDetailDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $InfoDetailDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$InfoDetailDataDto {

 String get type; Map<String, dynamic> get item;
/// Create a copy of InfoDetailDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoDetailDataDtoCopyWith<InfoDetailDataDto> get copyWith => _$InfoDetailDataDtoCopyWithImpl<InfoDetailDataDto>(this as InfoDetailDataDto, _$identity);

  /// Serializes this InfoDetailDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfoDetailDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoDetailDataDto&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.item, _this.item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfoDetailDataDto;
  return Object.hash(runtimeType,_this.type,const DeepCollectionEquality().hash(_this.item));
}

@override
String toString() {
  final _this = this as InfoDetailDataDto;
  return 'InfoDetailDataDto(type: ${_this.type}, item: ${_this.item})';
}


}

/// @nodoc
abstract mixin class $InfoDetailDataDtoCopyWith<$Res>  {
  factory $InfoDetailDataDtoCopyWith(InfoDetailDataDto value, $Res Function(InfoDetailDataDto) _then) = _$InfoDetailDataDtoCopyWithImpl;
@useResult
$Res call({
 String type, Map<String, dynamic> item
});




}
/// @nodoc
class _$InfoDetailDataDtoCopyWithImpl<$Res>
    implements $InfoDetailDataDtoCopyWith<$Res> {
  _$InfoDetailDataDtoCopyWithImpl(this._self, this._then);

  final InfoDetailDataDto _self;
  final $Res Function(InfoDetailDataDto) _then;

/// Create a copy of InfoDetailDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? item = null,}) {
  return _then(InfoDetailDataDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [InfoDetailDataDto].
extension InfoDetailDataDtoPatterns on InfoDetailDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfoDetailDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfoDetailDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfoDetailDataDto value)  $default,){
final _that = this;
switch (_that) {
case _InfoDetailDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfoDetailDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _InfoDetailDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  Map<String, dynamic> item)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfoDetailDataDto() when $default != null:
return $default(_that.type,_that.item);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  Map<String, dynamic> item)  $default,) {final _that = this;
switch (_that) {
case _InfoDetailDataDto():
return $default(_that.type,_that.item);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  Map<String, dynamic> item)?  $default,) {final _that = this;
switch (_that) {
case _InfoDetailDataDto() when $default != null:
return $default(_that.type,_that.item);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfoDetailDataDto implements InfoDetailDataDto {
  const _InfoDetailDataDto({required this.type, required  Map<String, dynamic> item}): _item = item;
  factory _InfoDetailDataDto.fromJson(Map<String, dynamic> json) => _$InfoDetailDataDtoFromJson(json);

@override final  String type;
 final  Map<String, dynamic> _item;
@override Map<String, dynamic> get item {
  if (_item is EqualUnmodifiableMapView) return _item;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_item);
}


/// Create a copy of InfoDetailDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoDetailDataDtoCopyWith<_InfoDetailDataDto> get copyWith => __$InfoDetailDataDtoCopyWithImpl<_InfoDetailDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfoDetailDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoDetailDataDto&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.item, _item));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,const DeepCollectionEquality().hash(_item));
}

@override
String toString() {
    return 'InfoDetailDataDto(type: $type, item: $item)';
}


}

/// @nodoc
abstract mixin class _$InfoDetailDataDtoCopyWith<$Res> implements $InfoDetailDataDtoCopyWith<$Res> {
  factory _$InfoDetailDataDtoCopyWith(_InfoDetailDataDto value, $Res Function(_InfoDetailDataDto) _then) = __$InfoDetailDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String type, Map<String, dynamic> item
});




}
/// @nodoc
class __$InfoDetailDataDtoCopyWithImpl<$Res>
    implements _$InfoDetailDataDtoCopyWith<$Res> {
  __$InfoDetailDataDtoCopyWithImpl(this._self, this._then);

  final _InfoDetailDataDto _self;
  final $Res Function(_InfoDetailDataDto) _then;

/// Create a copy of InfoDetailDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? item = null,}) {
  return _then(_InfoDetailDataDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self._item : item // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
