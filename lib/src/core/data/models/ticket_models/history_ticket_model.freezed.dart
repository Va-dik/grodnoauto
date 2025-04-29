// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_ticket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HistoryTicketModel _$HistoryTicketModelFromJson(Map<String, dynamic> json) {
  return _HistoryTicketModel.fromJson(json);
}

/// @nodoc
mixin _$HistoryTicketModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  CarModel get car => throw _privateConstructorUsedError;

  /// Serializes this HistoryTicketModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoryTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoryTicketModelCopyWith<HistoryTicketModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoryTicketModelCopyWith<$Res> {
  factory $HistoryTicketModelCopyWith(
          HistoryTicketModel value, $Res Function(HistoryTicketModel) then) =
      _$HistoryTicketModelCopyWithImpl<$Res, HistoryTicketModel>;
  @useResult
  $Res call({String id, String title, String date, double price, CarModel car});

  $CarModelCopyWith<$Res> get car;
}

/// @nodoc
class _$HistoryTicketModelCopyWithImpl<$Res, $Val extends HistoryTicketModel>
    implements $HistoryTicketModelCopyWith<$Res> {
  _$HistoryTicketModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoryTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? date = null,
    Object? price = null,
    Object? car = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      car: null == car
          ? _value.car
          : car // ignore: cast_nullable_to_non_nullable
              as CarModel,
    ) as $Val);
  }

  /// Create a copy of HistoryTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CarModelCopyWith<$Res> get car {
    return $CarModelCopyWith<$Res>(_value.car, (value) {
      return _then(_value.copyWith(car: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HistoryTicketModelImplCopyWith<$Res>
    implements $HistoryTicketModelCopyWith<$Res> {
  factory _$$HistoryTicketModelImplCopyWith(_$HistoryTicketModelImpl value,
          $Res Function(_$HistoryTicketModelImpl) then) =
      __$$HistoryTicketModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String title, String date, double price, CarModel car});

  @override
  $CarModelCopyWith<$Res> get car;
}

/// @nodoc
class __$$HistoryTicketModelImplCopyWithImpl<$Res>
    extends _$HistoryTicketModelCopyWithImpl<$Res, _$HistoryTicketModelImpl>
    implements _$$HistoryTicketModelImplCopyWith<$Res> {
  __$$HistoryTicketModelImplCopyWithImpl(_$HistoryTicketModelImpl _value,
      $Res Function(_$HistoryTicketModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoryTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? date = null,
    Object? price = null,
    Object? car = null,
  }) {
    return _then(_$HistoryTicketModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      car: null == car
          ? _value.car
          : car // ignore: cast_nullable_to_non_nullable
              as CarModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoryTicketModelImpl implements _HistoryTicketModel {
  const _$HistoryTicketModelImpl(
      {required this.id,
      required this.title,
      required this.date,
      required this.price,
      required this.car});

  factory _$HistoryTicketModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoryTicketModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String date;
  @override
  final double price;
  @override
  final CarModel car;

  @override
  String toString() {
    return 'HistoryTicketModel(id: $id, title: $title, date: $date, price: $price, car: $car)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoryTicketModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.car, car) || other.car == car));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, date, price, car);

  /// Create a copy of HistoryTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoryTicketModelImplCopyWith<_$HistoryTicketModelImpl> get copyWith =>
      __$$HistoryTicketModelImplCopyWithImpl<_$HistoryTicketModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoryTicketModelImplToJson(
      this,
    );
  }
}

abstract class _HistoryTicketModel implements HistoryTicketModel {
  const factory _HistoryTicketModel(
      {required final String id,
      required final String title,
      required final String date,
      required final double price,
      required final CarModel car}) = _$HistoryTicketModelImpl;

  factory _HistoryTicketModel.fromJson(Map<String, dynamic> json) =
      _$HistoryTicketModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get date;
  @override
  double get price;
  @override
  CarModel get car;

  /// Create a copy of HistoryTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoryTicketModelImplCopyWith<_$HistoryTicketModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
