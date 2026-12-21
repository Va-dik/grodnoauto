// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrdersResponseDto {

 bool? get success; OrdersDataDto? get data;
/// Create a copy of OrdersResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersResponseDtoCopyWith<OrdersResponseDto> get copyWith => _$OrdersResponseDtoCopyWithImpl<OrdersResponseDto>(this as OrdersResponseDto, _$identity);

  /// Serializes this OrdersResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrdersResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrdersResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data);
}

@override
String toString() {
  final _this = this as OrdersResponseDto;
  return 'OrdersResponseDto(success: ${_this.success}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $OrdersResponseDtoCopyWith<$Res>  {
  factory $OrdersResponseDtoCopyWith(OrdersResponseDto value, $Res Function(OrdersResponseDto) _then) = _$OrdersResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success, OrdersDataDto? data
});


$OrdersDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$OrdersResponseDtoCopyWithImpl<$Res>
    implements $OrdersResponseDtoCopyWith<$Res> {
  _$OrdersResponseDtoCopyWithImpl(this._self, this._then);

  final OrdersResponseDto _self;
  final $Res Function(OrdersResponseDto) _then;

/// Create a copy of OrdersResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(OrdersResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as OrdersDataDto?,
  ));
}
/// Create a copy of OrdersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdersDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $OrdersDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrdersResponseDto].
extension OrdersResponseDtoPatterns on OrdersResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _OrdersResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  OrdersDataDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  OrdersDataDto? data)  $default,) {final _that = this;
switch (_that) {
case _OrdersResponseDto():
return $default(_that.success,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  OrdersDataDto? data)?  $default,) {final _that = this;
switch (_that) {
case _OrdersResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrdersResponseDto implements OrdersResponseDto {
  const _OrdersResponseDto({this.success, this.data});
  factory _OrdersResponseDto.fromJson(Map<String, dynamic> json) => _$OrdersResponseDtoFromJson(json);

@override final  bool? success;
@override final  OrdersDataDto? data;

/// Create a copy of OrdersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersResponseDtoCopyWith<_OrdersResponseDto> get copyWith => __$OrdersResponseDtoCopyWithImpl<_OrdersResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdersResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data);
}

@override
String toString() {
    return 'OrdersResponseDto(success: $success, data: $data)';
}


}

/// @nodoc
abstract mixin class _$OrdersResponseDtoCopyWith<$Res> implements $OrdersResponseDtoCopyWith<$Res> {
  factory _$OrdersResponseDtoCopyWith(_OrdersResponseDto value, $Res Function(_OrdersResponseDto) _then) = __$OrdersResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success, OrdersDataDto? data
});


@override $OrdersDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$OrdersResponseDtoCopyWithImpl<$Res>
    implements _$OrdersResponseDtoCopyWith<$Res> {
  __$OrdersResponseDtoCopyWithImpl(this._self, this._then);

  final _OrdersResponseDto _self;
  final $Res Function(_OrdersResponseDto) _then;

/// Create a copy of OrdersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(_OrdersResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as OrdersDataDto?,
  ));
}

/// Create a copy of OrdersResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrdersDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $OrdersDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$OrdersDataDto {

 List<OrderDto> get tickets;@JsonKey(name: 'tickets_count') int get ticketsCount;
/// Create a copy of OrdersDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersDataDtoCopyWith<OrdersDataDto> get copyWith => _$OrdersDataDtoCopyWithImpl<OrdersDataDto>(this as OrdersDataDto, _$identity);

  /// Serializes this OrdersDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrdersDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersDataDto&&const DeepCollectionEquality().equals(other.tickets, _this.tickets)&&(identical(other.ticketsCount, _this.ticketsCount) || other.ticketsCount == _this.ticketsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrdersDataDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tickets),_this.ticketsCount);
}

@override
String toString() {
  final _this = this as OrdersDataDto;
  return 'OrdersDataDto(tickets: ${_this.tickets}, ticketsCount: ${_this.ticketsCount})';
}


}

/// @nodoc
abstract mixin class $OrdersDataDtoCopyWith<$Res>  {
  factory $OrdersDataDtoCopyWith(OrdersDataDto value, $Res Function(OrdersDataDto) _then) = _$OrdersDataDtoCopyWithImpl;
@useResult
$Res call({
 List<OrderDto> tickets,@JsonKey(name: 'tickets_count') int ticketsCount
});




}
/// @nodoc
class _$OrdersDataDtoCopyWithImpl<$Res>
    implements $OrdersDataDtoCopyWith<$Res> {
  _$OrdersDataDtoCopyWithImpl(this._self, this._then);

  final OrdersDataDto _self;
  final $Res Function(OrdersDataDto) _then;

/// Create a copy of OrdersDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tickets = null,Object? ticketsCount = null,}) {
  return _then(OrdersDataDto(
tickets: null == tickets ? _self.tickets : tickets // ignore: cast_nullable_to_non_nullable
as List<OrderDto>,ticketsCount: null == ticketsCount ? _self.ticketsCount : ticketsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdersDataDto].
extension OrdersDataDtoPatterns on OrdersDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersDataDto value)  $default,){
final _that = this;
switch (_that) {
case _OrdersDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OrderDto> tickets, @JsonKey(name: 'tickets_count')  int ticketsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersDataDto() when $default != null:
return $default(_that.tickets,_that.ticketsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OrderDto> tickets, @JsonKey(name: 'tickets_count')  int ticketsCount)  $default,) {final _that = this;
switch (_that) {
case _OrdersDataDto():
return $default(_that.tickets,_that.ticketsCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OrderDto> tickets, @JsonKey(name: 'tickets_count')  int ticketsCount)?  $default,) {final _that = this;
switch (_that) {
case _OrdersDataDto() when $default != null:
return $default(_that.tickets,_that.ticketsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrdersDataDto implements OrdersDataDto {
  const _OrdersDataDto({ List<OrderDto> tickets = const [], @JsonKey(name: 'tickets_count') this.ticketsCount = 0}): _tickets = tickets;
  factory _OrdersDataDto.fromJson(Map<String, dynamic> json) => _$OrdersDataDtoFromJson(json);

 final  List<OrderDto> _tickets;
@override@JsonKey() List<OrderDto> get tickets {
  if (_tickets is EqualUnmodifiableListView) return _tickets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tickets);
}

@override@JsonKey(name: 'tickets_count') final  int ticketsCount;

/// Create a copy of OrdersDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersDataDtoCopyWith<_OrdersDataDto> get copyWith => __$OrdersDataDtoCopyWithImpl<_OrdersDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrdersDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersDataDto&&const DeepCollectionEquality().equals(other.tickets, _tickets)&&(identical(other.ticketsCount, ticketsCount) || other.ticketsCount == ticketsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tickets),ticketsCount);
}

@override
String toString() {
    return 'OrdersDataDto(tickets: $tickets, ticketsCount: $ticketsCount)';
}


}

/// @nodoc
abstract mixin class _$OrdersDataDtoCopyWith<$Res> implements $OrdersDataDtoCopyWith<$Res> {
  factory _$OrdersDataDtoCopyWith(_OrdersDataDto value, $Res Function(_OrdersDataDto) _then) = __$OrdersDataDtoCopyWithImpl;
@override @useResult
$Res call({
 List<OrderDto> tickets,@JsonKey(name: 'tickets_count') int ticketsCount
});




}
/// @nodoc
class __$OrdersDataDtoCopyWithImpl<$Res>
    implements _$OrdersDataDtoCopyWith<$Res> {
  __$OrdersDataDtoCopyWithImpl(this._self, this._then);

  final _OrdersDataDto _self;
  final $Res Function(_OrdersDataDto) _then;

/// Create a copy of OrdersDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tickets = null,Object? ticketsCount = null,}) {
  return _then(_OrdersDataDto(
tickets: null == tickets ? _self._tickets : tickets // ignore: cast_nullable_to_non_nullable
as List<OrderDto>,ticketsCount: null == ticketsCount ? _self.ticketsCount : ticketsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OrderResponseDto {

 bool? get success; OrderDataDto? get data;
/// Create a copy of OrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderResponseDtoCopyWith<OrderResponseDto> get copyWith => _$OrderResponseDtoCopyWithImpl<OrderResponseDto>(this as OrderResponseDto, _$identity);

  /// Serializes this OrderResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data);
}

@override
String toString() {
  final _this = this as OrderResponseDto;
  return 'OrderResponseDto(success: ${_this.success}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $OrderResponseDtoCopyWith<$Res>  {
  factory $OrderResponseDtoCopyWith(OrderResponseDto value, $Res Function(OrderResponseDto) _then) = _$OrderResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success, OrderDataDto? data
});


$OrderDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$OrderResponseDtoCopyWithImpl<$Res>
    implements $OrderResponseDtoCopyWith<$Res> {
  _$OrderResponseDtoCopyWithImpl(this._self, this._then);

  final OrderResponseDto _self;
  final $Res Function(OrderResponseDto) _then;

/// Create a copy of OrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(OrderResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as OrderDataDto?,
  ));
}
/// Create a copy of OrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $OrderDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderResponseDto].
extension OrderResponseDtoPatterns on OrderResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  OrderDataDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  OrderDataDto? data)  $default,) {final _that = this;
switch (_that) {
case _OrderResponseDto():
return $default(_that.success,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  OrderDataDto? data)?  $default,) {final _that = this;
switch (_that) {
case _OrderResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderResponseDto implements OrderResponseDto {
  const _OrderResponseDto({this.success, this.data});
  factory _OrderResponseDto.fromJson(Map<String, dynamic> json) => _$OrderResponseDtoFromJson(json);

@override final  bool? success;
@override final  OrderDataDto? data;

/// Create a copy of OrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderResponseDtoCopyWith<_OrderResponseDto> get copyWith => __$OrderResponseDtoCopyWithImpl<_OrderResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data);
}

@override
String toString() {
    return 'OrderResponseDto(success: $success, data: $data)';
}


}

/// @nodoc
abstract mixin class _$OrderResponseDtoCopyWith<$Res> implements $OrderResponseDtoCopyWith<$Res> {
  factory _$OrderResponseDtoCopyWith(_OrderResponseDto value, $Res Function(_OrderResponseDto) _then) = __$OrderResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success, OrderDataDto? data
});


@override $OrderDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$OrderResponseDtoCopyWithImpl<$Res>
    implements _$OrderResponseDtoCopyWith<$Res> {
  __$OrderResponseDtoCopyWithImpl(this._self, this._then);

  final _OrderResponseDto _self;
  final $Res Function(_OrderResponseDto) _then;

/// Create a copy of OrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(_OrderResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as OrderDataDto?,
  ));
}

/// Create a copy of OrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $OrderDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$OrderDataDto {

 OrderDto? get ticket;@JsonKey(name: 'tickets_count') int get ticketsCount;
/// Create a copy of OrderDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDataDtoCopyWith<OrderDataDto> get copyWith => _$OrderDataDtoCopyWithImpl<OrderDataDto>(this as OrderDataDto, _$identity);

  /// Serializes this OrderDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDataDto&&(identical(other.ticket, _this.ticket) || other.ticket == _this.ticket)&&(identical(other.ticketsCount, _this.ticketsCount) || other.ticketsCount == _this.ticketsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderDataDto;
  return Object.hash(runtimeType,_this.ticket,_this.ticketsCount);
}

@override
String toString() {
  final _this = this as OrderDataDto;
  return 'OrderDataDto(ticket: ${_this.ticket}, ticketsCount: ${_this.ticketsCount})';
}


}

/// @nodoc
abstract mixin class $OrderDataDtoCopyWith<$Res>  {
  factory $OrderDataDtoCopyWith(OrderDataDto value, $Res Function(OrderDataDto) _then) = _$OrderDataDtoCopyWithImpl;
@useResult
$Res call({
 OrderDto? ticket,@JsonKey(name: 'tickets_count') int ticketsCount
});


$OrderDtoCopyWith<$Res>? get ticket;

}
/// @nodoc
class _$OrderDataDtoCopyWithImpl<$Res>
    implements $OrderDataDtoCopyWith<$Res> {
  _$OrderDataDtoCopyWithImpl(this._self, this._then);

  final OrderDataDto _self;
  final $Res Function(OrderDataDto) _then;

/// Create a copy of OrderDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ticket = freezed,Object? ticketsCount = null,}) {
  return _then(OrderDataDto(
ticket: freezed == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as OrderDto?,ticketsCount: null == ticketsCount ? _self.ticketsCount : ticketsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of OrderDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDtoCopyWith<$Res>? get ticket {
    if (_self.ticket == null) {
    return null;
  }

  return $OrderDtoCopyWith<$Res>(_self.ticket!, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderDataDto].
extension OrderDataDtoPatterns on OrderDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDataDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderDto? ticket, @JsonKey(name: 'tickets_count')  int ticketsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDataDto() when $default != null:
return $default(_that.ticket,_that.ticketsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderDto? ticket, @JsonKey(name: 'tickets_count')  int ticketsCount)  $default,) {final _that = this;
switch (_that) {
case _OrderDataDto():
return $default(_that.ticket,_that.ticketsCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderDto? ticket, @JsonKey(name: 'tickets_count')  int ticketsCount)?  $default,) {final _that = this;
switch (_that) {
case _OrderDataDto() when $default != null:
return $default(_that.ticket,_that.ticketsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderDataDto implements OrderDataDto {
  const _OrderDataDto({this.ticket, @JsonKey(name: 'tickets_count') this.ticketsCount = 0});
  factory _OrderDataDto.fromJson(Map<String, dynamic> json) => _$OrderDataDtoFromJson(json);

@override final  OrderDto? ticket;
@override@JsonKey(name: 'tickets_count') final  int ticketsCount;

/// Create a copy of OrderDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDataDtoCopyWith<_OrderDataDto> get copyWith => __$OrderDataDtoCopyWithImpl<_OrderDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDataDto&&(identical(other.ticket, ticket) || other.ticket == ticket)&&(identical(other.ticketsCount, ticketsCount) || other.ticketsCount == ticketsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ticket,ticketsCount);
}

@override
String toString() {
    return 'OrderDataDto(ticket: $ticket, ticketsCount: $ticketsCount)';
}


}

/// @nodoc
abstract mixin class _$OrderDataDtoCopyWith<$Res> implements $OrderDataDtoCopyWith<$Res> {
  factory _$OrderDataDtoCopyWith(_OrderDataDto value, $Res Function(_OrderDataDto) _then) = __$OrderDataDtoCopyWithImpl;
@override @useResult
$Res call({
 OrderDto? ticket,@JsonKey(name: 'tickets_count') int ticketsCount
});


@override $OrderDtoCopyWith<$Res>? get ticket;

}
/// @nodoc
class __$OrderDataDtoCopyWithImpl<$Res>
    implements _$OrderDataDtoCopyWith<$Res> {
  __$OrderDataDtoCopyWithImpl(this._self, this._then);

  final _OrderDataDto _self;
  final $Res Function(_OrderDataDto) _then;

/// Create a copy of OrderDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ticket = freezed,Object? ticketsCount = null,}) {
  return _then(_OrderDataDto(
ticket: freezed == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as OrderDto?,ticketsCount: null == ticketsCount ? _self.ticketsCount : ticketsCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of OrderDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDtoCopyWith<$Res>? get ticket {
    if (_self.ticket == null) {
    return null;
  }

  return $OrderDtoCopyWith<$Res>(_self.ticket!, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}


/// @nodoc
mixin _$CreateOrderResponseDto {

 bool? get success; OrderDto? get ticket;
/// Create a copy of CreateOrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateOrderResponseDtoCopyWith<CreateOrderResponseDto> get copyWith => _$CreateOrderResponseDtoCopyWithImpl<CreateOrderResponseDto>(this as CreateOrderResponseDto, _$identity);

  /// Serializes this CreateOrderResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateOrderResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateOrderResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.ticket, _this.ticket) || other.ticket == _this.ticket));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateOrderResponseDto;
  return Object.hash(runtimeType,_this.success,_this.ticket);
}

@override
String toString() {
  final _this = this as CreateOrderResponseDto;
  return 'CreateOrderResponseDto(success: ${_this.success}, ticket: ${_this.ticket})';
}


}

/// @nodoc
abstract mixin class $CreateOrderResponseDtoCopyWith<$Res>  {
  factory $CreateOrderResponseDtoCopyWith(CreateOrderResponseDto value, $Res Function(CreateOrderResponseDto) _then) = _$CreateOrderResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success, OrderDto? ticket
});


$OrderDtoCopyWith<$Res>? get ticket;

}
/// @nodoc
class _$CreateOrderResponseDtoCopyWithImpl<$Res>
    implements $CreateOrderResponseDtoCopyWith<$Res> {
  _$CreateOrderResponseDtoCopyWithImpl(this._self, this._then);

  final CreateOrderResponseDto _self;
  final $Res Function(CreateOrderResponseDto) _then;

/// Create a copy of CreateOrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? ticket = freezed,}) {
  return _then(CreateOrderResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,ticket: freezed == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as OrderDto?,
  ));
}
/// Create a copy of CreateOrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDtoCopyWith<$Res>? get ticket {
    if (_self.ticket == null) {
    return null;
  }

  return $OrderDtoCopyWith<$Res>(_self.ticket!, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateOrderResponseDto].
extension CreateOrderResponseDtoPatterns on CreateOrderResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateOrderResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateOrderResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateOrderResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateOrderResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateOrderResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateOrderResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  OrderDto? ticket)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateOrderResponseDto() when $default != null:
return $default(_that.success,_that.ticket);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  OrderDto? ticket)  $default,) {final _that = this;
switch (_that) {
case _CreateOrderResponseDto():
return $default(_that.success,_that.ticket);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  OrderDto? ticket)?  $default,) {final _that = this;
switch (_that) {
case _CreateOrderResponseDto() when $default != null:
return $default(_that.success,_that.ticket);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateOrderResponseDto implements CreateOrderResponseDto {
  const _CreateOrderResponseDto({this.success, this.ticket});
  factory _CreateOrderResponseDto.fromJson(Map<String, dynamic> json) => _$CreateOrderResponseDtoFromJson(json);

@override final  bool? success;
@override final  OrderDto? ticket;

/// Create a copy of CreateOrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateOrderResponseDtoCopyWith<_CreateOrderResponseDto> get copyWith => __$CreateOrderResponseDtoCopyWithImpl<_CreateOrderResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateOrderResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateOrderResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.ticket, ticket) || other.ticket == ticket));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,ticket);
}

@override
String toString() {
    return 'CreateOrderResponseDto(success: $success, ticket: $ticket)';
}


}

/// @nodoc
abstract mixin class _$CreateOrderResponseDtoCopyWith<$Res> implements $CreateOrderResponseDtoCopyWith<$Res> {
  factory _$CreateOrderResponseDtoCopyWith(_CreateOrderResponseDto value, $Res Function(_CreateOrderResponseDto) _then) = __$CreateOrderResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success, OrderDto? ticket
});


@override $OrderDtoCopyWith<$Res>? get ticket;

}
/// @nodoc
class __$CreateOrderResponseDtoCopyWithImpl<$Res>
    implements _$CreateOrderResponseDtoCopyWith<$Res> {
  __$CreateOrderResponseDtoCopyWithImpl(this._self, this._then);

  final _CreateOrderResponseDto _self;
  final $Res Function(_CreateOrderResponseDto) _then;

/// Create a copy of CreateOrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? ticket = freezed,}) {
  return _then(_CreateOrderResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,ticket: freezed == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as OrderDto?,
  ));
}

/// Create a copy of CreateOrderResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDtoCopyWith<$Res>? get ticket {
    if (_self.ticket == null) {
    return null;
  }

  return $OrderDtoCopyWith<$Res>(_self.ticket!, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}


/// @nodoc
mixin _$TicketActionResponseDto {

 bool? get success;
/// Create a copy of TicketActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketActionResponseDtoCopyWith<TicketActionResponseDto> get copyWith => _$TicketActionResponseDtoCopyWithImpl<TicketActionResponseDto>(this as TicketActionResponseDto, _$identity);

  /// Serializes this TicketActionResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TicketActionResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketActionResponseDto&&(identical(other.success, _this.success) || other.success == _this.success));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TicketActionResponseDto;
  return Object.hash(runtimeType,_this.success);
}

@override
String toString() {
  final _this = this as TicketActionResponseDto;
  return 'TicketActionResponseDto(success: ${_this.success})';
}


}

/// @nodoc
abstract mixin class $TicketActionResponseDtoCopyWith<$Res>  {
  factory $TicketActionResponseDtoCopyWith(TicketActionResponseDto value, $Res Function(TicketActionResponseDto) _then) = _$TicketActionResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success
});




}
/// @nodoc
class _$TicketActionResponseDtoCopyWithImpl<$Res>
    implements $TicketActionResponseDtoCopyWith<$Res> {
  _$TicketActionResponseDtoCopyWithImpl(this._self, this._then);

  final TicketActionResponseDto _self;
  final $Res Function(TicketActionResponseDto) _then;

/// Create a copy of TicketActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,}) {
  return _then(TicketActionResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [TicketActionResponseDto].
extension TicketActionResponseDtoPatterns on TicketActionResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TicketActionResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TicketActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TicketActionResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _TicketActionResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TicketActionResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _TicketActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketActionResponseDto() when $default != null:
return $default(_that.success);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success)  $default,) {final _that = this;
switch (_that) {
case _TicketActionResponseDto():
return $default(_that.success);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success)?  $default,) {final _that = this;
switch (_that) {
case _TicketActionResponseDto() when $default != null:
return $default(_that.success);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketActionResponseDto implements TicketActionResponseDto {
  const _TicketActionResponseDto({this.success});
  factory _TicketActionResponseDto.fromJson(Map<String, dynamic> json) => _$TicketActionResponseDtoFromJson(json);

@override final  bool? success;

/// Create a copy of TicketActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketActionResponseDtoCopyWith<_TicketActionResponseDto> get copyWith => __$TicketActionResponseDtoCopyWithImpl<_TicketActionResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketActionResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketActionResponseDto&&(identical(other.success, success) || other.success == success));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success);
}

@override
String toString() {
    return 'TicketActionResponseDto(success: $success)';
}


}

/// @nodoc
abstract mixin class _$TicketActionResponseDtoCopyWith<$Res> implements $TicketActionResponseDtoCopyWith<$Res> {
  factory _$TicketActionResponseDtoCopyWith(_TicketActionResponseDto value, $Res Function(_TicketActionResponseDto) _then) = __$TicketActionResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success
});




}
/// @nodoc
class __$TicketActionResponseDtoCopyWithImpl<$Res>
    implements _$TicketActionResponseDtoCopyWith<$Res> {
  __$TicketActionResponseDtoCopyWithImpl(this._self, this._then);

  final _TicketActionResponseDto _self;
  final $Res Function(_TicketActionResponseDto) _then;

/// Create a copy of TicketActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,}) {
  return _then(_TicketActionResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
