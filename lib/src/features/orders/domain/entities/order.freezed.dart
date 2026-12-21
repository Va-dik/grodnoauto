// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Order {

 int get id; int? get number; String get name; String? get phone; String? get status; int get type; String? get description; List<String> get media; OrderCar? get car; List<OrderComment> get comments; String? get createdAt; int get unreadAdminCommentsCount; String? get lastActivityAt;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Order;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.media, _this.media)&&(identical(other.car, _this.car) || other.car == _this.car)&&const DeepCollectionEquality().equals(other.comments, _this.comments)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.unreadAdminCommentsCount, _this.unreadAdminCommentsCount) || other.unreadAdminCommentsCount == _this.unreadAdminCommentsCount)&&(identical(other.lastActivityAt, _this.lastActivityAt) || other.lastActivityAt == _this.lastActivityAt));
}


@override
int get hashCode {
  final _this = this as Order;
  return Object.hash(runtimeType,_this.id,_this.number,_this.name,_this.phone,_this.status,_this.type,_this.description,const DeepCollectionEquality().hash(_this.media),_this.car,const DeepCollectionEquality().hash(_this.comments),_this.createdAt,_this.unreadAdminCommentsCount,_this.lastActivityAt);
}

@override
String toString() {
  final _this = this as Order;
  return 'Order(id: ${_this.id}, number: ${_this.number}, name: ${_this.name}, phone: ${_this.phone}, status: ${_this.status}, type: ${_this.type}, description: ${_this.description}, media: ${_this.media}, car: ${_this.car}, comments: ${_this.comments}, createdAt: ${_this.createdAt}, unreadAdminCommentsCount: ${_this.unreadAdminCommentsCount}, lastActivityAt: ${_this.lastActivityAt})';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 int id, int? number, String name, String? phone, String? status, int type, String? description, List<String> media, OrderCar? car, List<OrderComment> comments, String? createdAt, int unreadAdminCommentsCount, String? lastActivityAt
});


$OrderCarCopyWith<$Res>? get car;

}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = freezed,Object? name = null,Object? phone = freezed,Object? status = freezed,Object? type = null,Object? description = freezed,Object? media = null,Object? car = freezed,Object? comments = null,Object? createdAt = freezed,Object? unreadAdminCommentsCount = null,Object? lastActivityAt = freezed,}) {
  return _then(Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<String>,car: freezed == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as OrderCar?,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as List<OrderComment>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,unreadAdminCommentsCount: null == unreadAdminCommentsCount ? _self.unreadAdminCommentsCount : unreadAdminCommentsCount // ignore: cast_nullable_to_non_nullable
as int,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCarCopyWith<$Res>? get car {
    if (_self.car == null) {
    return null;
  }

  return $OrderCarCopyWith<$Res>(_self.car!, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? number,  String name,  String? phone,  String? status,  int type,  String? description,  List<String> media,  OrderCar? car,  List<OrderComment> comments,  String? createdAt,  int unreadAdminCommentsCount,  String? lastActivityAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? number,  String name,  String? phone,  String? status,  int type,  String? description,  List<String> media,  OrderCar? car,  List<OrderComment> comments,  String? createdAt,  int unreadAdminCommentsCount,  String? lastActivityAt)  $default,) {final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? number,  String name,  String? phone,  String? status,  int type,  String? description,  List<String> media,  OrderCar? car,  List<OrderComment> comments,  String? createdAt,  int unreadAdminCommentsCount,  String? lastActivityAt)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.number,_that.name,_that.phone,_that.status,_that.type,_that.description,_that.media,_that.car,_that.comments,_that.createdAt,_that.unreadAdminCommentsCount,_that.lastActivityAt);case _:
  return null;

}
}

}

/// @nodoc


class _Order implements Order {
  const _Order({required this.id, this.number, required this.name, this.phone, this.status, required this.type, this.description,  List<String> media = const [], this.car,  List<OrderComment> comments = const [], this.createdAt, this.unreadAdminCommentsCount = 0, this.lastActivityAt}): _media = media,_comments = comments;
  

@override final  int id;
@override final  int? number;
@override final  String name;
@override final  String? phone;
@override final  String? status;
@override final  int type;
@override final  String? description;
 final  List<String> _media;
@override@JsonKey() List<String> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

@override final  OrderCar? car;
 final  List<OrderComment> _comments;
@override@JsonKey() List<OrderComment> get comments {
  if (_comments is EqualUnmodifiableListView) return _comments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comments);
}

@override final  String? createdAt;
@override@JsonKey() final  int unreadAdminCommentsCount;
@override final  String? lastActivityAt;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.media, _media)&&(identical(other.car, car) || other.car == car)&&const DeepCollectionEquality().equals(other.comments, _comments)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.unreadAdminCommentsCount, unreadAdminCommentsCount) || other.unreadAdminCommentsCount == unreadAdminCommentsCount)&&(identical(other.lastActivityAt, lastActivityAt) || other.lastActivityAt == lastActivityAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,number,name,phone,status,type,description,const DeepCollectionEquality().hash(_media),car,const DeepCollectionEquality().hash(_comments),createdAt,unreadAdminCommentsCount,lastActivityAt);
}

@override
String toString() {
    return 'Order(id: $id, number: $number, name: $name, phone: $phone, status: $status, type: $type, description: $description, media: $media, car: $car, comments: $comments, createdAt: $createdAt, unreadAdminCommentsCount: $unreadAdminCommentsCount, lastActivityAt: $lastActivityAt)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 int id, int? number, String name, String? phone, String? status, int type, String? description, List<String> media, OrderCar? car, List<OrderComment> comments, String? createdAt, int unreadAdminCommentsCount, String? lastActivityAt
});


@override $OrderCarCopyWith<$Res>? get car;

}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = freezed,Object? name = null,Object? phone = freezed,Object? status = freezed,Object? type = null,Object? description = freezed,Object? media = null,Object? car = freezed,Object? comments = null,Object? createdAt = freezed,Object? unreadAdminCommentsCount = null,Object? lastActivityAt = freezed,}) {
  return _then(_Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<String>,car: freezed == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as OrderCar?,comments: null == comments ? _self._comments : comments // ignore: cast_nullable_to_non_nullable
as List<OrderComment>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,unreadAdminCommentsCount: null == unreadAdminCommentsCount ? _self.unreadAdminCommentsCount : unreadAdminCommentsCount // ignore: cast_nullable_to_non_nullable
as int,lastActivityAt: freezed == lastActivityAt ? _self.lastActivityAt : lastActivityAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCarCopyWith<$Res>? get car {
    if (_self.car == null) {
    return null;
  }

  return $OrderCarCopyWith<$Res>(_self.car!, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}

/// @nodoc
mixin _$OrderCar {

 String? get brand; String? get model; int? get year; String? get vin;
/// Create a copy of OrderCar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCarCopyWith<OrderCar> get copyWith => _$OrderCarCopyWithImpl<OrderCar>(this as OrderCar, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderCar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCar&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.vin, _this.vin) || other.vin == _this.vin));
}


@override
int get hashCode {
  final _this = this as OrderCar;
  return Object.hash(runtimeType,_this.brand,_this.model,_this.year,_this.vin);
}

@override
String toString() {
  final _this = this as OrderCar;
  return 'OrderCar(brand: ${_this.brand}, model: ${_this.model}, year: ${_this.year}, vin: ${_this.vin})';
}


}

/// @nodoc
abstract mixin class $OrderCarCopyWith<$Res>  {
  factory $OrderCarCopyWith(OrderCar value, $Res Function(OrderCar) _then) = _$OrderCarCopyWithImpl;
@useResult
$Res call({
 String? brand, String? model, int? year, String? vin
});




}
/// @nodoc
class _$OrderCarCopyWithImpl<$Res>
    implements $OrderCarCopyWith<$Res> {
  _$OrderCarCopyWithImpl(this._self, this._then);

  final OrderCar _self;
  final $Res Function(OrderCar) _then;

/// Create a copy of OrderCar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? vin = freezed,}) {
  return _then(OrderCar(
brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,vin: freezed == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderCar].
extension OrderCarPatterns on OrderCar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCar value)  $default,){
final _that = this;
switch (_that) {
case _OrderCar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCar value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCar() when $default != null:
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
case _OrderCar() when $default != null:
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
case _OrderCar():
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
case _OrderCar() when $default != null:
return $default(_that.brand,_that.model,_that.year,_that.vin);case _:
  return null;

}
}

}

/// @nodoc


class _OrderCar implements OrderCar {
  const _OrderCar({this.brand, this.model, this.year, this.vin});
  

@override final  String? brand;
@override final  String? model;
@override final  int? year;
@override final  String? vin;

/// Create a copy of OrderCar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCarCopyWith<_OrderCar> get copyWith => __$OrderCarCopyWithImpl<_OrderCar>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCar&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.year, year) || other.year == year)&&(identical(other.vin, vin) || other.vin == vin));
}


@override
int get hashCode {
    return Object.hash(runtimeType,brand,model,year,vin);
}

@override
String toString() {
    return 'OrderCar(brand: $brand, model: $model, year: $year, vin: $vin)';
}


}

/// @nodoc
abstract mixin class _$OrderCarCopyWith<$Res> implements $OrderCarCopyWith<$Res> {
  factory _$OrderCarCopyWith(_OrderCar value, $Res Function(_OrderCar) _then) = __$OrderCarCopyWithImpl;
@override @useResult
$Res call({
 String? brand, String? model, int? year, String? vin
});




}
/// @nodoc
class __$OrderCarCopyWithImpl<$Res>
    implements _$OrderCarCopyWith<$Res> {
  __$OrderCarCopyWithImpl(this._self, this._then);

  final _OrderCar _self;
  final $Res Function(_OrderCar) _then;

/// Create a copy of OrderCar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? vin = freezed,}) {
  return _then(_OrderCar(
brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,vin: freezed == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$OrderComment {

 int get id; String? get title; String get message; String get type; String? get createdAt;
/// Create a copy of OrderComment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCommentCopyWith<OrderComment> get copyWith => _$OrderCommentCopyWithImpl<OrderComment>(this as OrderComment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderComment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderComment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as OrderComment;
  return Object.hash(runtimeType,_this.id,_this.title,_this.message,_this.type,_this.createdAt);
}

@override
String toString() {
  final _this = this as OrderComment;
  return 'OrderComment(id: ${_this.id}, title: ${_this.title}, message: ${_this.message}, type: ${_this.type}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $OrderCommentCopyWith<$Res>  {
  factory $OrderCommentCopyWith(OrderComment value, $Res Function(OrderComment) _then) = _$OrderCommentCopyWithImpl;
@useResult
$Res call({
 int id, String? title, String message, String type, String? createdAt
});




}
/// @nodoc
class _$OrderCommentCopyWithImpl<$Res>
    implements $OrderCommentCopyWith<$Res> {
  _$OrderCommentCopyWithImpl(this._self, this._then);

  final OrderComment _self;
  final $Res Function(OrderComment) _then;

/// Create a copy of OrderComment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? message = null,Object? type = null,Object? createdAt = freezed,}) {
  return _then(OrderComment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderComment].
extension OrderCommentPatterns on OrderComment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderComment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderComment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderComment value)  $default,){
final _that = this;
switch (_that) {
case _OrderComment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderComment value)?  $default,){
final _that = this;
switch (_that) {
case _OrderComment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? title,  String message,  String type,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderComment() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? title,  String message,  String type,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _OrderComment():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? title,  String message,  String type,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderComment() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.type,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _OrderComment implements OrderComment {
  const _OrderComment({required this.id, this.title, required this.message, required this.type, this.createdAt});
  

@override final  int id;
@override final  String? title;
@override final  String message;
@override final  String type;
@override final  String? createdAt;

/// Create a copy of OrderComment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCommentCopyWith<_OrderComment> get copyWith => __$OrderCommentCopyWithImpl<_OrderComment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderComment&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.type, type) || other.type == type)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,message,type,createdAt);
}

@override
String toString() {
    return 'OrderComment(id: $id, title: $title, message: $message, type: $type, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OrderCommentCopyWith<$Res> implements $OrderCommentCopyWith<$Res> {
  factory _$OrderCommentCopyWith(_OrderComment value, $Res Function(_OrderComment) _then) = __$OrderCommentCopyWithImpl;
@override @useResult
$Res call({
 int id, String? title, String message, String type, String? createdAt
});




}
/// @nodoc
class __$OrderCommentCopyWithImpl<$Res>
    implements _$OrderCommentCopyWith<$Res> {
  __$OrderCommentCopyWithImpl(this._self, this._then);

  final _OrderComment _self;
  final $Res Function(_OrderComment) _then;

/// Create a copy of OrderComment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? message = null,Object? type = null,Object? createdAt = freezed,}) {
  return _then(_OrderComment(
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
