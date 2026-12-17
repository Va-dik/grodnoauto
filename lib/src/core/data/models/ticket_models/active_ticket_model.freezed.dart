// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_ticket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveTicketModel {

 TicketModel get ticket; String get completionStatus;
/// Create a copy of ActiveTicketModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveTicketModelCopyWith<ActiveTicketModel> get copyWith => _$ActiveTicketModelCopyWithImpl<ActiveTicketModel>(this as ActiveTicketModel, _$identity);

  /// Serializes this ActiveTicketModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActiveTicketModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveTicketModel&&(identical(other.ticket, _this.ticket) || other.ticket == _this.ticket)&&(identical(other.completionStatus, _this.completionStatus) || other.completionStatus == _this.completionStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActiveTicketModel;
  return Object.hash(runtimeType,_this.ticket,_this.completionStatus);
}

@override
String toString() {
  final _this = this as ActiveTicketModel;
  return 'ActiveTicketModel(ticket: ${_this.ticket}, completionStatus: ${_this.completionStatus})';
}


}

/// @nodoc
abstract mixin class $ActiveTicketModelCopyWith<$Res>  {
  factory $ActiveTicketModelCopyWith(ActiveTicketModel value, $Res Function(ActiveTicketModel) _then) = _$ActiveTicketModelCopyWithImpl;
@useResult
$Res call({
 TicketModel ticket, String completionStatus
});


$TicketModelCopyWith<$Res> get ticket;

}
/// @nodoc
class _$ActiveTicketModelCopyWithImpl<$Res>
    implements $ActiveTicketModelCopyWith<$Res> {
  _$ActiveTicketModelCopyWithImpl(this._self, this._then);

  final ActiveTicketModel _self;
  final $Res Function(ActiveTicketModel) _then;

/// Create a copy of ActiveTicketModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ticket = null,Object? completionStatus = null,}) {
  return _then(ActiveTicketModel(
ticket: null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as TicketModel,completionStatus: null == completionStatus ? _self.completionStatus : completionStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ActiveTicketModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketModelCopyWith<$Res> get ticket {
  
  return $TicketModelCopyWith<$Res>(_self.ticket, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActiveTicketModel].
extension ActiveTicketModelPatterns on ActiveTicketModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveTicketModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveTicketModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveTicketModel value)  $default,){
final _that = this;
switch (_that) {
case _ActiveTicketModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveTicketModel value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveTicketModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TicketModel ticket,  String completionStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveTicketModel() when $default != null:
return $default(_that.ticket,_that.completionStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TicketModel ticket,  String completionStatus)  $default,) {final _that = this;
switch (_that) {
case _ActiveTicketModel():
return $default(_that.ticket,_that.completionStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TicketModel ticket,  String completionStatus)?  $default,) {final _that = this;
switch (_that) {
case _ActiveTicketModel() when $default != null:
return $default(_that.ticket,_that.completionStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActiveTicketModel implements ActiveTicketModel {
  const _ActiveTicketModel({required this.ticket, required this.completionStatus});
  factory _ActiveTicketModel.fromJson(Map<String, dynamic> json) => _$ActiveTicketModelFromJson(json);

@override final  TicketModel ticket;
@override final  String completionStatus;

/// Create a copy of ActiveTicketModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveTicketModelCopyWith<_ActiveTicketModel> get copyWith => __$ActiveTicketModelCopyWithImpl<_ActiveTicketModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActiveTicketModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveTicketModel&&(identical(other.ticket, ticket) || other.ticket == ticket)&&(identical(other.completionStatus, completionStatus) || other.completionStatus == completionStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ticket,completionStatus);
}

@override
String toString() {
    return 'ActiveTicketModel(ticket: $ticket, completionStatus: $completionStatus)';
}


}

/// @nodoc
abstract mixin class _$ActiveTicketModelCopyWith<$Res> implements $ActiveTicketModelCopyWith<$Res> {
  factory _$ActiveTicketModelCopyWith(_ActiveTicketModel value, $Res Function(_ActiveTicketModel) _then) = __$ActiveTicketModelCopyWithImpl;
@override @useResult
$Res call({
 TicketModel ticket, String completionStatus
});


@override $TicketModelCopyWith<$Res> get ticket;

}
/// @nodoc
class __$ActiveTicketModelCopyWithImpl<$Res>
    implements _$ActiveTicketModelCopyWith<$Res> {
  __$ActiveTicketModelCopyWithImpl(this._self, this._then);

  final _ActiveTicketModel _self;
  final $Res Function(_ActiveTicketModel) _then;

/// Create a copy of ActiveTicketModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ticket = null,Object? completionStatus = null,}) {
  return _then(_ActiveTicketModel(
ticket: null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as TicketModel,completionStatus: null == completionStatus ? _self.completionStatus : completionStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ActiveTicketModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TicketModelCopyWith<$Res> get ticket {
  
  return $TicketModelCopyWith<$Res>(_self.ticket, (value) {
    return _then(_self.copyWith(ticket: value));
  });
}
}

// dart format on
