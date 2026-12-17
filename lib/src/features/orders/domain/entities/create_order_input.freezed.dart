// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_order_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateOrderInput {

 int get type; int? get shopId; int? get carId; String? get name; String? get phone; String? get description; List<String> get mediaPaths;
/// Create a copy of CreateOrderInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateOrderInputCopyWith<CreateOrderInput> get copyWith => _$CreateOrderInputCopyWithImpl<CreateOrderInput>(this as CreateOrderInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateOrderInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateOrderInput&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.shopId, _this.shopId) || other.shopId == _this.shopId)&&(identical(other.carId, _this.carId) || other.carId == _this.carId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.mediaPaths, _this.mediaPaths));
}


@override
int get hashCode {
  final _this = this as CreateOrderInput;
  return Object.hash(runtimeType,_this.type,_this.shopId,_this.carId,_this.name,_this.phone,_this.description,const DeepCollectionEquality().hash(_this.mediaPaths));
}

@override
String toString() {
  final _this = this as CreateOrderInput;
  return 'CreateOrderInput(type: ${_this.type}, shopId: ${_this.shopId}, carId: ${_this.carId}, name: ${_this.name}, phone: ${_this.phone}, description: ${_this.description}, mediaPaths: ${_this.mediaPaths})';
}


}

/// @nodoc
abstract mixin class $CreateOrderInputCopyWith<$Res>  {
  factory $CreateOrderInputCopyWith(CreateOrderInput value, $Res Function(CreateOrderInput) _then) = _$CreateOrderInputCopyWithImpl;
@useResult
$Res call({
 int type, int? shopId, int? carId, String? name, String? phone, String? description, List<String> mediaPaths
});




}
/// @nodoc
class _$CreateOrderInputCopyWithImpl<$Res>
    implements $CreateOrderInputCopyWith<$Res> {
  _$CreateOrderInputCopyWithImpl(this._self, this._then);

  final CreateOrderInput _self;
  final $Res Function(CreateOrderInput) _then;

/// Create a copy of CreateOrderInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? shopId = freezed,Object? carId = freezed,Object? name = freezed,Object? phone = freezed,Object? description = freezed,Object? mediaPaths = null,}) {
  return _then(CreateOrderInput(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,shopId: freezed == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as int?,carId: freezed == carId ? _self.carId : carId // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,mediaPaths: null == mediaPaths ? _self.mediaPaths : mediaPaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateOrderInput].
extension CreateOrderInputPatterns on CreateOrderInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateOrderInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateOrderInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateOrderInput value)  $default,){
final _that = this;
switch (_that) {
case _CreateOrderInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateOrderInput value)?  $default,){
final _that = this;
switch (_that) {
case _CreateOrderInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int type,  int? shopId,  int? carId,  String? name,  String? phone,  String? description,  List<String> mediaPaths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateOrderInput() when $default != null:
return $default(_that.type,_that.shopId,_that.carId,_that.name,_that.phone,_that.description,_that.mediaPaths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int type,  int? shopId,  int? carId,  String? name,  String? phone,  String? description,  List<String> mediaPaths)  $default,) {final _that = this;
switch (_that) {
case _CreateOrderInput():
return $default(_that.type,_that.shopId,_that.carId,_that.name,_that.phone,_that.description,_that.mediaPaths);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int type,  int? shopId,  int? carId,  String? name,  String? phone,  String? description,  List<String> mediaPaths)?  $default,) {final _that = this;
switch (_that) {
case _CreateOrderInput() when $default != null:
return $default(_that.type,_that.shopId,_that.carId,_that.name,_that.phone,_that.description,_that.mediaPaths);case _:
  return null;

}
}

}

/// @nodoc


class _CreateOrderInput implements CreateOrderInput {
  const _CreateOrderInput({required this.type, this.shopId, this.carId, this.name, this.phone, this.description,  List<String> mediaPaths = const []}): _mediaPaths = mediaPaths;
  

@override final  int type;
@override final  int? shopId;
@override final  int? carId;
@override final  String? name;
@override final  String? phone;
@override final  String? description;
 final  List<String> _mediaPaths;
@override@JsonKey() List<String> get mediaPaths {
  if (_mediaPaths is EqualUnmodifiableListView) return _mediaPaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mediaPaths);
}


/// Create a copy of CreateOrderInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateOrderInputCopyWith<_CreateOrderInput> get copyWith => __$CreateOrderInputCopyWithImpl<_CreateOrderInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateOrderInput&&(identical(other.type, type) || other.type == type)&&(identical(other.shopId, shopId) || other.shopId == shopId)&&(identical(other.carId, carId) || other.carId == carId)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.mediaPaths, _mediaPaths));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,shopId,carId,name,phone,description,const DeepCollectionEquality().hash(_mediaPaths));
}

@override
String toString() {
    return 'CreateOrderInput(type: $type, shopId: $shopId, carId: $carId, name: $name, phone: $phone, description: $description, mediaPaths: $mediaPaths)';
}


}

/// @nodoc
abstract mixin class _$CreateOrderInputCopyWith<$Res> implements $CreateOrderInputCopyWith<$Res> {
  factory _$CreateOrderInputCopyWith(_CreateOrderInput value, $Res Function(_CreateOrderInput) _then) = __$CreateOrderInputCopyWithImpl;
@override @useResult
$Res call({
 int type, int? shopId, int? carId, String? name, String? phone, String? description, List<String> mediaPaths
});




}
/// @nodoc
class __$CreateOrderInputCopyWithImpl<$Res>
    implements _$CreateOrderInputCopyWith<$Res> {
  __$CreateOrderInputCopyWithImpl(this._self, this._then);

  final _CreateOrderInput _self;
  final $Res Function(_CreateOrderInput) _then;

/// Create a copy of CreateOrderInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? shopId = freezed,Object? carId = freezed,Object? name = freezed,Object? phone = freezed,Object? description = freezed,Object? mediaPaths = null,}) {
  return _then(_CreateOrderInput(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,shopId: freezed == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as int?,carId: freezed == carId ? _self.carId : carId // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,mediaPaths: null == mediaPaths ? _self._mediaPaths : mediaPaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
