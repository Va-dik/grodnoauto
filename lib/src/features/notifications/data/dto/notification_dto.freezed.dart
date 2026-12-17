// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationDto {

 int get id; String? get title; String? get message; String? get type;@JsonKey(name: 'is_read', fromJson: _readFromJson) bool get isRead;@JsonKey(name: 'created_at') String get createdAt; String? get image; NotificationLinkDto? get link;
/// Create a copy of NotificationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationDtoCopyWith<NotificationDto> get copyWith => _$NotificationDtoCopyWithImpl<NotificationDto>(this as NotificationDto, _$identity);

  /// Serializes this NotificationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.link, _this.link) || other.link == _this.link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.message,_this.type,_this.isRead,_this.createdAt,_this.image,_this.link);
}

@override
String toString() {
  final _this = this as NotificationDto;
  return 'NotificationDto(id: ${_this.id}, title: ${_this.title}, message: ${_this.message}, type: ${_this.type}, isRead: ${_this.isRead}, createdAt: ${_this.createdAt}, image: ${_this.image}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $NotificationDtoCopyWith<$Res>  {
  factory $NotificationDtoCopyWith(NotificationDto value, $Res Function(NotificationDto) _then) = _$NotificationDtoCopyWithImpl;
@useResult
$Res call({
 int id, String? title, String? message, String? type,@JsonKey(name: 'is_read', fromJson: _readFromJson) bool isRead,@JsonKey(name: 'created_at') String createdAt, String? image, NotificationLinkDto? link
});


$NotificationLinkDtoCopyWith<$Res>? get link;

}
/// @nodoc
class _$NotificationDtoCopyWithImpl<$Res>
    implements $NotificationDtoCopyWith<$Res> {
  _$NotificationDtoCopyWithImpl(this._self, this._then);

  final NotificationDto _self;
  final $Res Function(NotificationDto) _then;

/// Create a copy of NotificationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? message = freezed,Object? type = freezed,Object? isRead = null,Object? createdAt = null,Object? image = freezed,Object? link = freezed,}) {
  return _then(NotificationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as NotificationLinkDto?,
  ));
}
/// Create a copy of NotificationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationLinkDtoCopyWith<$Res>? get link {
    if (_self.link == null) {
    return null;
  }

  return $NotificationLinkDtoCopyWith<$Res>(_self.link!, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationDto].
extension NotificationDtoPatterns on NotificationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? title,  String? message,  String? type, @JsonKey(name: 'is_read', fromJson: _readFromJson)  bool isRead, @JsonKey(name: 'created_at')  String createdAt,  String? image,  NotificationLinkDto? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationDto() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.type,_that.isRead,_that.createdAt,_that.image,_that.link);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? title,  String? message,  String? type, @JsonKey(name: 'is_read', fromJson: _readFromJson)  bool isRead, @JsonKey(name: 'created_at')  String createdAt,  String? image,  NotificationLinkDto? link)  $default,) {final _that = this;
switch (_that) {
case _NotificationDto():
return $default(_that.id,_that.title,_that.message,_that.type,_that.isRead,_that.createdAt,_that.image,_that.link);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? title,  String? message,  String? type, @JsonKey(name: 'is_read', fromJson: _readFromJson)  bool isRead, @JsonKey(name: 'created_at')  String createdAt,  String? image,  NotificationLinkDto? link)?  $default,) {final _that = this;
switch (_that) {
case _NotificationDto() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.type,_that.isRead,_that.createdAt,_that.image,_that.link);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationDto implements NotificationDto {
  const _NotificationDto({required this.id, this.title, this.message, this.type, @JsonKey(name: 'is_read', fromJson: _readFromJson) this.isRead = false, @JsonKey(name: 'created_at') required this.createdAt, this.image, this.link});
  factory _NotificationDto.fromJson(Map<String, dynamic> json) => _$NotificationDtoFromJson(json);

@override final  int id;
@override final  String? title;
@override final  String? message;
@override final  String? type;
@override@JsonKey(name: 'is_read', fromJson: _readFromJson) final  bool isRead;
@override@JsonKey(name: 'created_at') final  String createdAt;
@override final  String? image;
@override final  NotificationLinkDto? link;

/// Create a copy of NotificationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationDtoCopyWith<_NotificationDto> get copyWith => __$NotificationDtoCopyWithImpl<_NotificationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.type, type) || other.type == type)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.image, image) || other.image == image)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,message,type,isRead,createdAt,image,link);
}

@override
String toString() {
    return 'NotificationDto(id: $id, title: $title, message: $message, type: $type, isRead: $isRead, createdAt: $createdAt, image: $image, link: $link)';
}


}

/// @nodoc
abstract mixin class _$NotificationDtoCopyWith<$Res> implements $NotificationDtoCopyWith<$Res> {
  factory _$NotificationDtoCopyWith(_NotificationDto value, $Res Function(_NotificationDto) _then) = __$NotificationDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String? title, String? message, String? type,@JsonKey(name: 'is_read', fromJson: _readFromJson) bool isRead,@JsonKey(name: 'created_at') String createdAt, String? image, NotificationLinkDto? link
});


@override $NotificationLinkDtoCopyWith<$Res>? get link;

}
/// @nodoc
class __$NotificationDtoCopyWithImpl<$Res>
    implements _$NotificationDtoCopyWith<$Res> {
  __$NotificationDtoCopyWithImpl(this._self, this._then);

  final _NotificationDto _self;
  final $Res Function(_NotificationDto) _then;

/// Create a copy of NotificationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? message = freezed,Object? type = freezed,Object? isRead = null,Object? createdAt = null,Object? image = freezed,Object? link = freezed,}) {
  return _then(_NotificationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as NotificationLinkDto?,
  ));
}

/// Create a copy of NotificationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationLinkDtoCopyWith<$Res>? get link {
    if (_self.link == null) {
    return null;
  }

  return $NotificationLinkDtoCopyWith<$Res>(_self.link!, (value) {
    return _then(_self.copyWith(link: value));
  });
}
}


/// @nodoc
mixin _$NotificationLinkDto {

 String? get type; String? get target; String? get url;
/// Create a copy of NotificationLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationLinkDtoCopyWith<NotificationLinkDto> get copyWith => _$NotificationLinkDtoCopyWithImpl<NotificationLinkDto>(this as NotificationLinkDto, _$identity);

  /// Serializes this NotificationLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationLinkDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationLinkDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.url, _this.url) || other.url == _this.url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationLinkDto;
  return Object.hash(runtimeType,_this.type,_this.target,_this.url);
}

@override
String toString() {
  final _this = this as NotificationLinkDto;
  return 'NotificationLinkDto(type: ${_this.type}, target: ${_this.target}, url: ${_this.url})';
}


}

/// @nodoc
abstract mixin class $NotificationLinkDtoCopyWith<$Res>  {
  factory $NotificationLinkDtoCopyWith(NotificationLinkDto value, $Res Function(NotificationLinkDto) _then) = _$NotificationLinkDtoCopyWithImpl;
@useResult
$Res call({
 String? type, String? target, String? url
});




}
/// @nodoc
class _$NotificationLinkDtoCopyWithImpl<$Res>
    implements $NotificationLinkDtoCopyWith<$Res> {
  _$NotificationLinkDtoCopyWithImpl(this._self, this._then);

  final NotificationLinkDto _self;
  final $Res Function(NotificationLinkDto) _then;

/// Create a copy of NotificationLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = freezed,Object? target = freezed,Object? url = freezed,}) {
  return _then(NotificationLinkDto(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationLinkDto].
extension NotificationLinkDtoPatterns on NotificationLinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationLinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationLinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationLinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? type,  String? target,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationLinkDto() when $default != null:
return $default(_that.type,_that.target,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? type,  String? target,  String? url)  $default,) {final _that = this;
switch (_that) {
case _NotificationLinkDto():
return $default(_that.type,_that.target,_that.url);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? type,  String? target,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _NotificationLinkDto() when $default != null:
return $default(_that.type,_that.target,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationLinkDto implements NotificationLinkDto {
  const _NotificationLinkDto({this.type, this.target, this.url});
  factory _NotificationLinkDto.fromJson(Map<String, dynamic> json) => _$NotificationLinkDtoFromJson(json);

@override final  String? type;
@override final  String? target;
@override final  String? url;

/// Create a copy of NotificationLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationLinkDtoCopyWith<_NotificationLinkDto> get copyWith => __$NotificationLinkDtoCopyWithImpl<_NotificationLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationLinkDto&&(identical(other.type, type) || other.type == type)&&(identical(other.target, target) || other.target == target)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,target,url);
}

@override
String toString() {
    return 'NotificationLinkDto(type: $type, target: $target, url: $url)';
}


}

/// @nodoc
abstract mixin class _$NotificationLinkDtoCopyWith<$Res> implements $NotificationLinkDtoCopyWith<$Res> {
  factory _$NotificationLinkDtoCopyWith(_NotificationLinkDto value, $Res Function(_NotificationLinkDto) _then) = __$NotificationLinkDtoCopyWithImpl;
@override @useResult
$Res call({
 String? type, String? target, String? url
});




}
/// @nodoc
class __$NotificationLinkDtoCopyWithImpl<$Res>
    implements _$NotificationLinkDtoCopyWith<$Res> {
  __$NotificationLinkDtoCopyWithImpl(this._self, this._then);

  final _NotificationLinkDto _self;
  final $Res Function(_NotificationLinkDto) _then;

/// Create a copy of NotificationLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = freezed,Object? target = freezed,Object? url = freezed,}) {
  return _then(_NotificationLinkDto(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationListResponseDto {

 String get status; List<NotificationDto> get data; NotificationPaginationDto? get meta;@JsonKey(name: 'unread_count') int get unreadCount;
/// Create a copy of NotificationListResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationListResponseDtoCopyWith<NotificationListResponseDto> get copyWith => _$NotificationListResponseDtoCopyWithImpl<NotificationListResponseDto>(this as NotificationListResponseDto, _$identity);

  /// Serializes this NotificationListResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationListResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationListResponseDto&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.meta, _this.meta) || other.meta == _this.meta)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationListResponseDto;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.data),_this.meta,_this.unreadCount);
}

@override
String toString() {
  final _this = this as NotificationListResponseDto;
  return 'NotificationListResponseDto(status: ${_this.status}, data: ${_this.data}, meta: ${_this.meta}, unreadCount: ${_this.unreadCount})';
}


}

/// @nodoc
abstract mixin class $NotificationListResponseDtoCopyWith<$Res>  {
  factory $NotificationListResponseDtoCopyWith(NotificationListResponseDto value, $Res Function(NotificationListResponseDto) _then) = _$NotificationListResponseDtoCopyWithImpl;
@useResult
$Res call({
 String status, List<NotificationDto> data, NotificationPaginationDto? meta,@JsonKey(name: 'unread_count') int unreadCount
});


$NotificationPaginationDtoCopyWith<$Res>? get meta;

}
/// @nodoc
class _$NotificationListResponseDtoCopyWithImpl<$Res>
    implements $NotificationListResponseDtoCopyWith<$Res> {
  _$NotificationListResponseDtoCopyWithImpl(this._self, this._then);

  final NotificationListResponseDto _self;
  final $Res Function(NotificationListResponseDto) _then;

/// Create a copy of NotificationListResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? data = null,Object? meta = freezed,Object? unreadCount = null,}) {
  return _then(NotificationListResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<NotificationDto>,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as NotificationPaginationDto?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of NotificationListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPaginationDtoCopyWith<$Res>? get meta {
    if (_self.meta == null) {
    return null;
  }

  return $NotificationPaginationDtoCopyWith<$Res>(_self.meta!, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationListResponseDto].
extension NotificationListResponseDtoPatterns on NotificationListResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationListResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationListResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationListResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationListResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationListResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationListResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  List<NotificationDto> data,  NotificationPaginationDto? meta, @JsonKey(name: 'unread_count')  int unreadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationListResponseDto() when $default != null:
return $default(_that.status,_that.data,_that.meta,_that.unreadCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  List<NotificationDto> data,  NotificationPaginationDto? meta, @JsonKey(name: 'unread_count')  int unreadCount)  $default,) {final _that = this;
switch (_that) {
case _NotificationListResponseDto():
return $default(_that.status,_that.data,_that.meta,_that.unreadCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  List<NotificationDto> data,  NotificationPaginationDto? meta, @JsonKey(name: 'unread_count')  int unreadCount)?  $default,) {final _that = this;
switch (_that) {
case _NotificationListResponseDto() when $default != null:
return $default(_that.status,_that.data,_that.meta,_that.unreadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationListResponseDto implements NotificationListResponseDto {
  const _NotificationListResponseDto({required this.status,  List<NotificationDto> data = const [], this.meta, @JsonKey(name: 'unread_count') this.unreadCount = 0}): _data = data;
  factory _NotificationListResponseDto.fromJson(Map<String, dynamic> json) => _$NotificationListResponseDtoFromJson(json);

@override final  String status;
 final  List<NotificationDto> _data;
@override@JsonKey() List<NotificationDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  NotificationPaginationDto? meta;
@override@JsonKey(name: 'unread_count') final  int unreadCount;

/// Create a copy of NotificationListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationListResponseDtoCopyWith<_NotificationListResponseDto> get copyWith => __$NotificationListResponseDtoCopyWithImpl<_NotificationListResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationListResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationListResponseDto&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.meta, meta) || other.meta == meta)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_data),meta,unreadCount);
}

@override
String toString() {
    return 'NotificationListResponseDto(status: $status, data: $data, meta: $meta, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class _$NotificationListResponseDtoCopyWith<$Res> implements $NotificationListResponseDtoCopyWith<$Res> {
  factory _$NotificationListResponseDtoCopyWith(_NotificationListResponseDto value, $Res Function(_NotificationListResponseDto) _then) = __$NotificationListResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String status, List<NotificationDto> data, NotificationPaginationDto? meta,@JsonKey(name: 'unread_count') int unreadCount
});


@override $NotificationPaginationDtoCopyWith<$Res>? get meta;

}
/// @nodoc
class __$NotificationListResponseDtoCopyWithImpl<$Res>
    implements _$NotificationListResponseDtoCopyWith<$Res> {
  __$NotificationListResponseDtoCopyWithImpl(this._self, this._then);

  final _NotificationListResponseDto _self;
  final $Res Function(_NotificationListResponseDto) _then;

/// Create a copy of NotificationListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? data = null,Object? meta = freezed,Object? unreadCount = null,}) {
  return _then(_NotificationListResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<NotificationDto>,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as NotificationPaginationDto?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of NotificationListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPaginationDtoCopyWith<$Res>? get meta {
    if (_self.meta == null) {
    return null;
  }

  return $NotificationPaginationDtoCopyWith<$Res>(_self.meta!, (value) {
    return _then(_self.copyWith(meta: value));
  });
}
}


/// @nodoc
mixin _$NotificationResponseDto {

 String get status; NotificationDto? get data;
/// Create a copy of NotificationResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationResponseDtoCopyWith<NotificationResponseDto> get copyWith => _$NotificationResponseDtoCopyWithImpl<NotificationResponseDto>(this as NotificationResponseDto, _$identity);

  /// Serializes this NotificationResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationResponseDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationResponseDto;
  return Object.hash(runtimeType,_this.status,_this.data);
}

@override
String toString() {
  final _this = this as NotificationResponseDto;
  return 'NotificationResponseDto(status: ${_this.status}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $NotificationResponseDtoCopyWith<$Res>  {
  factory $NotificationResponseDtoCopyWith(NotificationResponseDto value, $Res Function(NotificationResponseDto) _then) = _$NotificationResponseDtoCopyWithImpl;
@useResult
$Res call({
 String status, NotificationDto? data
});


$NotificationDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$NotificationResponseDtoCopyWithImpl<$Res>
    implements $NotificationResponseDtoCopyWith<$Res> {
  _$NotificationResponseDtoCopyWithImpl(this._self, this._then);

  final NotificationResponseDto _self;
  final $Res Function(NotificationResponseDto) _then;

/// Create a copy of NotificationResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? data = freezed,}) {
  return _then(NotificationResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NotificationDto?,
  ));
}
/// Create a copy of NotificationResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NotificationDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationResponseDto].
extension NotificationResponseDtoPatterns on NotificationResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  NotificationDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationResponseDto() when $default != null:
return $default(_that.status,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  NotificationDto? data)  $default,) {final _that = this;
switch (_that) {
case _NotificationResponseDto():
return $default(_that.status,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  NotificationDto? data)?  $default,) {final _that = this;
switch (_that) {
case _NotificationResponseDto() when $default != null:
return $default(_that.status,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationResponseDto implements NotificationResponseDto {
  const _NotificationResponseDto({required this.status, this.data});
  factory _NotificationResponseDto.fromJson(Map<String, dynamic> json) => _$NotificationResponseDtoFromJson(json);

@override final  String status;
@override final  NotificationDto? data;

/// Create a copy of NotificationResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationResponseDtoCopyWith<_NotificationResponseDto> get copyWith => __$NotificationResponseDtoCopyWithImpl<_NotificationResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationResponseDto&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,data);
}

@override
String toString() {
    return 'NotificationResponseDto(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class _$NotificationResponseDtoCopyWith<$Res> implements $NotificationResponseDtoCopyWith<$Res> {
  factory _$NotificationResponseDtoCopyWith(_NotificationResponseDto value, $Res Function(_NotificationResponseDto) _then) = __$NotificationResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String status, NotificationDto? data
});


@override $NotificationDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$NotificationResponseDtoCopyWithImpl<$Res>
    implements _$NotificationResponseDtoCopyWith<$Res> {
  __$NotificationResponseDtoCopyWithImpl(this._self, this._then);

  final _NotificationResponseDto _self;
  final $Res Function(_NotificationResponseDto) _then;

/// Create a copy of NotificationResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? data = freezed,}) {
  return _then(_NotificationResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NotificationDto?,
  ));
}

/// Create a copy of NotificationResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NotificationDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$NotificationActionResponseDto {

 String get status; String? get message;
/// Create a copy of NotificationActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationActionResponseDtoCopyWith<NotificationActionResponseDto> get copyWith => _$NotificationActionResponseDtoCopyWithImpl<NotificationActionResponseDto>(this as NotificationActionResponseDto, _$identity);

  /// Serializes this NotificationActionResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationActionResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationActionResponseDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationActionResponseDto;
  return Object.hash(runtimeType,_this.status,_this.message);
}

@override
String toString() {
  final _this = this as NotificationActionResponseDto;
  return 'NotificationActionResponseDto(status: ${_this.status}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $NotificationActionResponseDtoCopyWith<$Res>  {
  factory $NotificationActionResponseDtoCopyWith(NotificationActionResponseDto value, $Res Function(NotificationActionResponseDto) _then) = _$NotificationActionResponseDtoCopyWithImpl;
@useResult
$Res call({
 String status, String? message
});




}
/// @nodoc
class _$NotificationActionResponseDtoCopyWithImpl<$Res>
    implements $NotificationActionResponseDtoCopyWith<$Res> {
  _$NotificationActionResponseDtoCopyWithImpl(this._self, this._then);

  final NotificationActionResponseDto _self;
  final $Res Function(NotificationActionResponseDto) _then;

/// Create a copy of NotificationActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? message = freezed,}) {
  return _then(NotificationActionResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationActionResponseDto].
extension NotificationActionResponseDtoPatterns on NotificationActionResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationActionResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationActionResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationActionResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationActionResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationActionResponseDto() when $default != null:
return $default(_that.status,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String? message)  $default,) {final _that = this;
switch (_that) {
case _NotificationActionResponseDto():
return $default(_that.status,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _NotificationActionResponseDto() when $default != null:
return $default(_that.status,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationActionResponseDto implements NotificationActionResponseDto {
  const _NotificationActionResponseDto({required this.status, this.message});
  factory _NotificationActionResponseDto.fromJson(Map<String, dynamic> json) => _$NotificationActionResponseDtoFromJson(json);

@override final  String status;
@override final  String? message;

/// Create a copy of NotificationActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationActionResponseDtoCopyWith<_NotificationActionResponseDto> get copyWith => __$NotificationActionResponseDtoCopyWithImpl<_NotificationActionResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationActionResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationActionResponseDto&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,message);
}

@override
String toString() {
    return 'NotificationActionResponseDto(status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class _$NotificationActionResponseDtoCopyWith<$Res> implements $NotificationActionResponseDtoCopyWith<$Res> {
  factory _$NotificationActionResponseDtoCopyWith(_NotificationActionResponseDto value, $Res Function(_NotificationActionResponseDto) _then) = __$NotificationActionResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String status, String? message
});




}
/// @nodoc
class __$NotificationActionResponseDtoCopyWithImpl<$Res>
    implements _$NotificationActionResponseDtoCopyWith<$Res> {
  __$NotificationActionResponseDtoCopyWithImpl(this._self, this._then);

  final _NotificationActionResponseDto _self;
  final $Res Function(_NotificationActionResponseDto) _then;

/// Create a copy of NotificationActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? message = freezed,}) {
  return _then(_NotificationActionResponseDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationPaginationDto {

@JsonKey(name: 'current_page') int get currentPage;@JsonKey(name: 'last_page') int get lastPage;@JsonKey(name: 'per_page') int get perPage; int get total;
/// Create a copy of NotificationPaginationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPaginationDtoCopyWith<NotificationPaginationDto> get copyWith => _$NotificationPaginationDtoCopyWithImpl<NotificationPaginationDto>(this as NotificationPaginationDto, _$identity);

  /// Serializes this NotificationPaginationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationPaginationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPaginationDto&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.perPage, _this.perPage) || other.perPage == _this.perPage)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationPaginationDto;
  return Object.hash(runtimeType,_this.currentPage,_this.lastPage,_this.perPage,_this.total);
}

@override
String toString() {
  final _this = this as NotificationPaginationDto;
  return 'NotificationPaginationDto(currentPage: ${_this.currentPage}, lastPage: ${_this.lastPage}, perPage: ${_this.perPage}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $NotificationPaginationDtoCopyWith<$Res>  {
  factory $NotificationPaginationDtoCopyWith(NotificationPaginationDto value, $Res Function(NotificationPaginationDto) _then) = _$NotificationPaginationDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_page') int currentPage,@JsonKey(name: 'last_page') int lastPage,@JsonKey(name: 'per_page') int perPage, int total
});




}
/// @nodoc
class _$NotificationPaginationDtoCopyWithImpl<$Res>
    implements $NotificationPaginationDtoCopyWith<$Res> {
  _$NotificationPaginationDtoCopyWithImpl(this._self, this._then);

  final NotificationPaginationDto _self;
  final $Res Function(NotificationPaginationDto) _then;

/// Create a copy of NotificationPaginationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = null,Object? lastPage = null,Object? perPage = null,Object? total = null,}) {
  return _then(NotificationPaginationDto(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationPaginationDto].
extension NotificationPaginationDtoPatterns on NotificationPaginationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationPaginationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationPaginationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationPaginationDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationPaginationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationPaginationDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationPaginationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int currentPage, @JsonKey(name: 'last_page')  int lastPage, @JsonKey(name: 'per_page')  int perPage,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationPaginationDto() when $default != null:
return $default(_that.currentPage,_that.lastPage,_that.perPage,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int currentPage, @JsonKey(name: 'last_page')  int lastPage, @JsonKey(name: 'per_page')  int perPage,  int total)  $default,) {final _that = this;
switch (_that) {
case _NotificationPaginationDto():
return $default(_that.currentPage,_that.lastPage,_that.perPage,_that.total);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_page')  int currentPage, @JsonKey(name: 'last_page')  int lastPage, @JsonKey(name: 'per_page')  int perPage,  int total)?  $default,) {final _that = this;
switch (_that) {
case _NotificationPaginationDto() when $default != null:
return $default(_that.currentPage,_that.lastPage,_that.perPage,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationPaginationDto implements NotificationPaginationDto {
  const _NotificationPaginationDto({@JsonKey(name: 'current_page') this.currentPage = 1, @JsonKey(name: 'last_page') this.lastPage = 1, @JsonKey(name: 'per_page') this.perPage = 20, this.total = 0});
  factory _NotificationPaginationDto.fromJson(Map<String, dynamic> json) => _$NotificationPaginationDtoFromJson(json);

@override@JsonKey(name: 'current_page') final  int currentPage;
@override@JsonKey(name: 'last_page') final  int lastPage;
@override@JsonKey(name: 'per_page') final  int perPage;
@override@JsonKey() final  int total;

/// Create a copy of NotificationPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPaginationDtoCopyWith<_NotificationPaginationDto> get copyWith => __$NotificationPaginationDtoCopyWithImpl<_NotificationPaginationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationPaginationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPaginationDto&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currentPage,lastPage,perPage,total);
}

@override
String toString() {
    return 'NotificationPaginationDto(currentPage: $currentPage, lastPage: $lastPage, perPage: $perPage, total: $total)';
}


}

/// @nodoc
abstract mixin class _$NotificationPaginationDtoCopyWith<$Res> implements $NotificationPaginationDtoCopyWith<$Res> {
  factory _$NotificationPaginationDtoCopyWith(_NotificationPaginationDto value, $Res Function(_NotificationPaginationDto) _then) = __$NotificationPaginationDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_page') int currentPage,@JsonKey(name: 'last_page') int lastPage,@JsonKey(name: 'per_page') int perPage, int total
});




}
/// @nodoc
class __$NotificationPaginationDtoCopyWithImpl<$Res>
    implements _$NotificationPaginationDtoCopyWith<$Res> {
  __$NotificationPaginationDtoCopyWithImpl(this._self, this._then);

  final _NotificationPaginationDto _self;
  final $Res Function(_NotificationPaginationDto) _then;

/// Create a copy of NotificationPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = null,Object? lastPage = null,Object? perPage = null,Object? total = null,}) {
  return _then(_NotificationPaginationDto(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
