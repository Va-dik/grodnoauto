// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_ticket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HistoryTicketModel {

 String get id; String get title; String get date; double get price; CarModel get car;
/// Create a copy of HistoryTicketModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryTicketModelCopyWith<HistoryTicketModel> get copyWith => _$HistoryTicketModelCopyWithImpl<HistoryTicketModel>(this as HistoryTicketModel, _$identity);

  /// Serializes this HistoryTicketModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HistoryTicketModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryTicketModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.car, _this.car) || other.car == _this.car));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HistoryTicketModel;
  return Object.hash(runtimeType,_this.id,_this.title,_this.date,_this.price,_this.car);
}

@override
String toString() {
  final _this = this as HistoryTicketModel;
  return 'HistoryTicketModel(id: ${_this.id}, title: ${_this.title}, date: ${_this.date}, price: ${_this.price}, car: ${_this.car})';
}


}

/// @nodoc
abstract mixin class $HistoryTicketModelCopyWith<$Res>  {
  factory $HistoryTicketModelCopyWith(HistoryTicketModel value, $Res Function(HistoryTicketModel) _then) = _$HistoryTicketModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String date, double price, CarModel car
});


$CarModelCopyWith<$Res> get car;

}
/// @nodoc
class _$HistoryTicketModelCopyWithImpl<$Res>
    implements $HistoryTicketModelCopyWith<$Res> {
  _$HistoryTicketModelCopyWithImpl(this._self, this._then);

  final HistoryTicketModel _self;
  final $Res Function(HistoryTicketModel) _then;

/// Create a copy of HistoryTicketModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? date = null,Object? price = null,Object? car = null,}) {
  return _then(HistoryTicketModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,car: null == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as CarModel,
  ));
}
/// Create a copy of HistoryTicketModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarModelCopyWith<$Res> get car {
  
  return $CarModelCopyWith<$Res>(_self.car, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}


/// Adds pattern-matching-related methods to [HistoryTicketModel].
extension HistoryTicketModelPatterns on HistoryTicketModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryTicketModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryTicketModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryTicketModel value)  $default,){
final _that = this;
switch (_that) {
case _HistoryTicketModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryTicketModel value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryTicketModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String date,  double price,  CarModel car)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryTicketModel() when $default != null:
return $default(_that.id,_that.title,_that.date,_that.price,_that.car);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String date,  double price,  CarModel car)  $default,) {final _that = this;
switch (_that) {
case _HistoryTicketModel():
return $default(_that.id,_that.title,_that.date,_that.price,_that.car);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String date,  double price,  CarModel car)?  $default,) {final _that = this;
switch (_that) {
case _HistoryTicketModel() when $default != null:
return $default(_that.id,_that.title,_that.date,_that.price,_that.car);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HistoryTicketModel implements HistoryTicketModel {
  const _HistoryTicketModel({required this.id, required this.title, required this.date, required this.price, required this.car});
  factory _HistoryTicketModel.fromJson(Map<String, dynamic> json) => _$HistoryTicketModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String date;
@override final  double price;
@override final  CarModel car;

/// Create a copy of HistoryTicketModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryTicketModelCopyWith<_HistoryTicketModel> get copyWith => __$HistoryTicketModelCopyWithImpl<_HistoryTicketModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HistoryTicketModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryTicketModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.date, date) || other.date == date)&&(identical(other.price, price) || other.price == price)&&(identical(other.car, car) || other.car == car));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,date,price,car);
}

@override
String toString() {
    return 'HistoryTicketModel(id: $id, title: $title, date: $date, price: $price, car: $car)';
}


}

/// @nodoc
abstract mixin class _$HistoryTicketModelCopyWith<$Res> implements $HistoryTicketModelCopyWith<$Res> {
  factory _$HistoryTicketModelCopyWith(_HistoryTicketModel value, $Res Function(_HistoryTicketModel) _then) = __$HistoryTicketModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String date, double price, CarModel car
});


@override $CarModelCopyWith<$Res> get car;

}
/// @nodoc
class __$HistoryTicketModelCopyWithImpl<$Res>
    implements _$HistoryTicketModelCopyWith<$Res> {
  __$HistoryTicketModelCopyWithImpl(this._self, this._then);

  final _HistoryTicketModel _self;
  final $Res Function(_HistoryTicketModel) _then;

/// Create a copy of HistoryTicketModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? date = null,Object? price = null,Object? car = null,}) {
  return _then(_HistoryTicketModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,car: null == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as CarModel,
  ));
}

/// Create a copy of HistoryTicketModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarModelCopyWith<$Res> get car {
  
  return $CarModelCopyWith<$Res>(_self.car, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}

// dart format on
