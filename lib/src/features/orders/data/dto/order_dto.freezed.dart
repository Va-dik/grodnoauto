// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderDto {

 int get id; int? get number; String get name; String? get phone; String? get status; int get type; String? get description;@JsonKey(fromJson: _mediaFromJson) List<String> get media; OrderCarDto? get car;@JsonKey(fromJson: _commentsFromJson) List<OrderCommentDto> get comments;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'unread_admin_comments_count') int get unreadAdminCommentsCount;@JsonKey(name: 'last_activity_at') String? get lastActivityAt;
/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDtoCopyWith<OrderDto> get copyWith => _$OrderDtoCopyWithImpl<OrderDto>(this as OrderDto, _$identity);

  /// Serializes this OrderDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.media, _this.media)&&(identical(other.car, _this.car) || other.car == _this.car)&&const DeepCollectionEquality().equals(other.comments, _this.comments)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.unreadAdminCommentsCount, _this.unreadAdminCommentsCount) || other.unreadAdminCommentsCount == _this.unreadAdminCommentsCount)&&(identical(other.lastActivityAt, _this.lastActivityAt) || other.lastActivityAt == _this.lastActivityAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderDto;
  return Object.hash(runtimeType,_this.id,_this.number,_this.name,_this.phone,_this.status,_this.type,_this.description,const DeepCollectionEquality().hash(_this.media),_this.car,const DeepCollectionEquality().hash(_this.comments),_this.createdAt,_this.unreadAdminCommentsCount,_this.lastActivityAt);
}

@override
String toString() {
  final _this = this as OrderDto;
  return 'OrderDto(id: ${_this.id}, number: ${_this.number}, name: ${_this.name}, phone: ${_this.phone}, status: ${_this.status}, type: ${_this.type}, description: ${_this.description}, media: ${_this.media}, car: ${_this.car}, comments: ${_this.comments}, createdAt: ${_this.createdAt}, unreadAdminCommentsCount: ${_this.unreadAdminCommentsCount}, lastActivityAt: ${_this.lastActivityAt})';
}


}

/// @nodoc
abstract mixin class $OrderDtoCopyWith<$Res>  {
  factory $OrderDtoCopyWith(OrderDto value, $Res Function(OrderDto) _then) = _$OrderDtoCopyWithImpl;
@useResult
$Res call({
 int id, int? number, String name, String? phone, String? status, int type, String? description,@JsonKey(fromJson: _mediaFromJson) List<String> media, OrderCarDto? car,@JsonKey(fromJson: _commentsFromJson) List<OrderCommentDto> comments,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'unread_admin_comments_count') int unreadAdminCommentsCount,@JsonKey(name: 'last_activity_at') String? lastActivityAt
});


$OrderCarDtoCopyWith<$Res>? get car;

}
/// @nodoc
class _$OrderDtoCopyWithImpl<$Res>
    implements $OrderDtoCopyWith<$Res> {
  _$OrderDtoCopyWithImpl(this._self, this._then);

  final OrderDto _self;
  final $Res Function(OrderDto) _then;

/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = freezed,Object? name = null,Object? phone = freezed,Object? status = freezed,Object? type = null,Object? description = freezed,Object? media = null,Object? car = freezed,Object? comments = null,Object? createdAt = freezed,Object? unreadAdminCommentsCount = null,Object? lastActivityAt = freezed,}) {
  return _then(OrderDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<String>,car: freezed == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as OrderCarDto?,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as List<OrderCommentDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,unreadAdminCommentsCount: null == unreadAdminCommentsCount ? _self.unreadAdminCommentsCount : unreadAdminCommentsCount // ignore: cast_nullable_to_non_nullable
as int,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCarDtoCopyWith<$Res>? get car {
    if (_self.car == null) {
    return null;
  }

  return $OrderCarDtoCopyWith<$Res>(_self.car!, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderDto].
extension OrderDtoPatterns on OrderDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? number,  String name,  String? phone,  String? status,  int type,  String? description, @JsonKey(fromJson: _mediaFromJson)  List<String> media,  OrderCarDto? car, @JsonKey(fromJson: _commentsFromJson)  List<OrderCommentDto> comments, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'unread_admin_comments_count')  int unreadAdminCommentsCount, @JsonKey(name: 'last_activity_at')  String? lastActivityAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.phone,_that.status,_that.type,_that.description,_that.media,_that.car,_that.comments,_that.createdAt,_that.unreadAdminCommentsCount,_that.lastActivityAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? number,  String name,  String? phone,  String? status,  int type,  String? description, @JsonKey(fromJson: _mediaFromJson)  List<String> media,  OrderCarDto? car, @JsonKey(fromJson: _commentsFromJson)  List<OrderCommentDto> comments, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'unread_admin_comments_count')  int unreadAdminCommentsCount, @JsonKey(name: 'last_activity_at')  String? lastActivityAt)  $default,) {final _that = this;
switch (_that) {
case _OrderDto():
return $default(_that.id,_that.number,_that.name,_that.phone,_that.status,_that.type,_that.description,_that.media,_that.car,_that.comments,_that.createdAt,_that.unreadAdminCommentsCount,_that.lastActivityAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? number,  String name,  String? phone,  String? status,  int type,  String? description, @JsonKey(fromJson: _mediaFromJson)  List<String> media,  OrderCarDto? car, @JsonKey(fromJson: _commentsFromJson)  List<OrderCommentDto> comments, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'unread_admin_comments_count')  int unreadAdminCommentsCount, @JsonKey(name: 'last_activity_at')  String? lastActivityAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.phone,_that.status,_that.type,_that.description,_that.media,_that.car,_that.comments,_that.createdAt,_that.unreadAdminCommentsCount,_that.lastActivityAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderDto implements OrderDto {
  const _OrderDto({required this.id, this.number, this.name = '', this.phone, this.status, this.type = 0, this.description, @JsonKey(fromJson: _mediaFromJson)  List<String> media = const [], this.car, @JsonKey(fromJson: _commentsFromJson)  List<OrderCommentDto> comments = const [], @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'unread_admin_comments_count') this.unreadAdminCommentsCount = 0, @JsonKey(name: 'last_activity_at') this.lastActivityAt}): _media = media,_comments = comments;
  factory _OrderDto.fromJson(Map<String, dynamic> json) => _$OrderDtoFromJson(json);

@override final  int id;
@override final  int? number;
@override@JsonKey() final  String name;
@override final  String? phone;
@override final  String? status;
@override@JsonKey() final  int type;
@override final  String? description;
 final  List<String> _media;
@override@JsonKey(fromJson: _mediaFromJson) List<String> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

@override final  OrderCarDto? car;
 final  List<OrderCommentDto> _comments;
@override@JsonKey(fromJson: _commentsFromJson) List<OrderCommentDto> get comments {
  if (_comments is EqualUnmodifiableListView) return _comments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comments);
}

@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'unread_admin_comments_count') final  int unreadAdminCommentsCount;
@override@JsonKey(name: 'last_activity_at') final  String? lastActivityAt;

/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDtoCopyWith<_OrderDto> get copyWith => __$OrderDtoCopyWithImpl<_OrderDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDto&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.media, _media)&&(identical(other.car, car) || other.car == car)&&const DeepCollectionEquality().equals(other.comments, _comments)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.unreadAdminCommentsCount, unreadAdminCommentsCount) || other.unreadAdminCommentsCount == unreadAdminCommentsCount)&&(identical(other.lastActivityAt, lastActivityAt) || other.lastActivityAt == lastActivityAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,number,name,phone,status,type,description,const DeepCollectionEquality().hash(_media),car,const DeepCollectionEquality().hash(_comments),createdAt,unreadAdminCommentsCount,lastActivityAt);
}

@override
String toString() {
    return 'OrderDto(id: $id, number: $number, name: $name, phone: $phone, status: $status, type: $type, description: $description, media: $media, car: $car, comments: $comments, createdAt: $createdAt, unreadAdminCommentsCount: $unreadAdminCommentsCount, lastActivityAt: $lastActivityAt)';
}


}

/// @nodoc
abstract mixin class _$OrderDtoCopyWith<$Res> implements $OrderDtoCopyWith<$Res> {
  factory _$OrderDtoCopyWith(_OrderDto value, $Res Function(_OrderDto) _then) = __$OrderDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int? number, String name, String? phone, String? status, int type, String? description,@JsonKey(fromJson: _mediaFromJson) List<String> media, OrderCarDto? car,@JsonKey(fromJson: _commentsFromJson) List<OrderCommentDto> comments,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'unread_admin_comments_count') int unreadAdminCommentsCount,@JsonKey(name: 'last_activity_at') String? lastActivityAt
});


@override $OrderCarDtoCopyWith<$Res>? get car;

}
/// @nodoc
class __$OrderDtoCopyWithImpl<$Res>
    implements _$OrderDtoCopyWith<$Res> {
  __$OrderDtoCopyWithImpl(this._self, this._then);

  final _OrderDto _self;
  final $Res Function(_OrderDto) _then;

/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = freezed,Object? name = null,Object? phone = freezed,Object? status = freezed,Object? type = null,Object? description = freezed,Object? media = null,Object? car = freezed,Object? comments = null,Object? createdAt = freezed,Object? unreadAdminCommentsCount = null,Object? lastActivityAt = freezed,}) {
  return _then(_OrderDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<String>,car: freezed == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as OrderCarDto?,comments: null == comments ? _self._comments : comments // ignore: cast_nullable_to_non_nullable
as List<OrderCommentDto>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,unreadAdminCommentsCount: null == unreadAdminCommentsCount ? _self.unreadAdminCommentsCount : unreadAdminCommentsCount // ignore: cast_nullable_to_non_nullable
as int,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCarDtoCopyWith<$Res>? get car {
    if (_self.car == null) {
    return null;
  }

  return $OrderCarDtoCopyWith<$Res>(_self.car!, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}


/// @nodoc
mixin _$OrderCarDto {

 String? get brand; String? get model; int? get year; String? get vin;
/// Create a copy of OrderCarDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCarDtoCopyWith<OrderCarDto> get copyWith => _$OrderCarDtoCopyWithImpl<OrderCarDto>(this as OrderCarDto, _$identity);

  /// Serializes this OrderCarDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderCarDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCarDto&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.vin, _this.vin) || other.vin == _this.vin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderCarDto;
  return Object.hash(runtimeType,_this.brand,_this.model,_this.year,_this.vin);
}

@override
String toString() {
  final _this = this as OrderCarDto;
  return 'OrderCarDto(brand: ${_this.brand}, model: ${_this.model}, year: ${_this.year}, vin: ${_this.vin})';
}


}

/// @nodoc
abstract mixin class $OrderCarDtoCopyWith<$Res>  {
  factory $OrderCarDtoCopyWith(OrderCarDto value, $Res Function(OrderCarDto) _then) = _$OrderCarDtoCopyWithImpl;
@useResult
$Res call({
 String? brand, String? model, int? year, String? vin
});




}
/// @nodoc
class _$OrderCarDtoCopyWithImpl<$Res>
    implements $OrderCarDtoCopyWith<$Res> {
  _$OrderCarDtoCopyWithImpl(this._self, this._then);

  final OrderCarDto _self;
  final $Res Function(OrderCarDto) _then;

/// Create a copy of OrderCarDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? vin = freezed,}) {
  return _then(OrderCarDto(
brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,vin: freezed == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderCarDto].
extension OrderCarDtoPatterns on OrderCarDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCarDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCarDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCarDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderCarDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCarDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCarDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? brand,  String? model,  int? year,  String? vin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderCarDto() when $default != null:
return $default(_that.brand,_that.model,_that.year,_that.vin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? brand,  String? model,  int? year,  String? vin)  $default,) {final _that = this;
switch (_that) {
case _OrderCarDto():
return $default(_that.brand,_that.model,_that.year,_that.vin);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? brand,  String? model,  int? year,  String? vin)?  $default,) {final _that = this;
switch (_that) {
case _OrderCarDto() when $default != null:
return $default(_that.brand,_that.model,_that.year,_that.vin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderCarDto implements OrderCarDto {
  const _OrderCarDto({this.brand, this.model, this.year, this.vin});
  factory _OrderCarDto.fromJson(Map<String, dynamic> json) => _$OrderCarDtoFromJson(json);

@override final  String? brand;
@override final  String? model;
@override final  int? year;
@override final  String? vin;

/// Create a copy of OrderCarDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCarDtoCopyWith<_OrderCarDto> get copyWith => __$OrderCarDtoCopyWithImpl<_OrderCarDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderCarDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCarDto&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.year, year) || other.year == year)&&(identical(other.vin, vin) || other.vin == vin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,brand,model,year,vin);
}

@override
String toString() {
    return 'OrderCarDto(brand: $brand, model: $model, year: $year, vin: $vin)';
}


}

/// @nodoc
abstract mixin class _$OrderCarDtoCopyWith<$Res> implements $OrderCarDtoCopyWith<$Res> {
  factory _$OrderCarDtoCopyWith(_OrderCarDto value, $Res Function(_OrderCarDto) _then) = __$OrderCarDtoCopyWithImpl;
@override @useResult
$Res call({
 String? brand, String? model, int? year, String? vin
});




}
/// @nodoc
class __$OrderCarDtoCopyWithImpl<$Res>
    implements _$OrderCarDtoCopyWith<$Res> {
  __$OrderCarDtoCopyWithImpl(this._self, this._then);

  final _OrderCarDto _self;
  final $Res Function(_OrderCarDto) _then;

/// Create a copy of OrderCarDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? vin = freezed,}) {
  return _then(_OrderCarDto(
brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,vin: freezed == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrderCommentDto {

 int get id; String? get title; String get message; String get type;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of OrderCommentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCommentDtoCopyWith<OrderCommentDto> get copyWith => _$OrderCommentDtoCopyWithImpl<OrderCommentDto>(this as OrderCommentDto, _$identity);

  /// Serializes this OrderCommentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderCommentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCommentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderCommentDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.message,_this.type,_this.createdAt);
}

@override
String toString() {
  final _this = this as OrderCommentDto;
  return 'OrderCommentDto(id: ${_this.id}, title: ${_this.title}, message: ${_this.message}, type: ${_this.type}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $OrderCommentDtoCopyWith<$Res>  {
  factory $OrderCommentDtoCopyWith(OrderCommentDto value, $Res Function(OrderCommentDto) _then) = _$OrderCommentDtoCopyWithImpl;
@useResult
$Res call({
 int id, String? title, String message, String type,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class _$OrderCommentDtoCopyWithImpl<$Res>
    implements $OrderCommentDtoCopyWith<$Res> {
  _$OrderCommentDtoCopyWithImpl(this._self, this._then);

  final OrderCommentDto _self;
  final $Res Function(OrderCommentDto) _then;

/// Create a copy of OrderCommentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? message = null,Object? type = null,Object? createdAt = freezed,}) {
  return _then(OrderCommentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderCommentDto].
extension OrderCommentDtoPatterns on OrderCommentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCommentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCommentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCommentDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderCommentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCommentDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCommentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? title,  String message,  String type, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderCommentDto() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.type,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? title,  String message,  String type, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _OrderCommentDto():
return $default(_that.id,_that.title,_that.message,_that.type,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? title,  String message,  String type, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderCommentDto() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.type,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderCommentDto implements OrderCommentDto {
  const _OrderCommentDto({required this.id, this.title, this.message = '', this.type = '', @JsonKey(name: 'created_at') this.createdAt});
  factory _OrderCommentDto.fromJson(Map<String, dynamic> json) => _$OrderCommentDtoFromJson(json);

@override final  int id;
@override final  String? title;
@override@JsonKey() final  String message;
@override@JsonKey() final  String type;
@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of OrderCommentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCommentDtoCopyWith<_OrderCommentDto> get copyWith => __$OrderCommentDtoCopyWithImpl<_OrderCommentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderCommentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCommentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.type, type) || other.type == type)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,message,type,createdAt);
}

@override
String toString() {
    return 'OrderCommentDto(id: $id, title: $title, message: $message, type: $type, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OrderCommentDtoCopyWith<$Res> implements $OrderCommentDtoCopyWith<$Res> {
  factory _$OrderCommentDtoCopyWith(_OrderCommentDto value, $Res Function(_OrderCommentDto) _then) = __$OrderCommentDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String? title, String message, String type,@JsonKey(name: 'created_at') String? createdAt
});




}
/// @nodoc
class __$OrderCommentDtoCopyWithImpl<$Res>
    implements _$OrderCommentDtoCopyWith<$Res> {
  __$OrderCommentDtoCopyWithImpl(this._self, this._then);

  final _OrderCommentDto _self;
  final $Res Function(_OrderCommentDto) _then;

/// Create a copy of OrderCommentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? message = null,Object? type = null,Object? createdAt = freezed,}) {
  return _then(_OrderCommentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
