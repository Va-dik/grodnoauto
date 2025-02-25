// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'car_card_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CarCardModel {
  String get imageUrl => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get subtitle => throw _privateConstructorUsedError;
  String get specs => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  double get monthlyPayment => throw _privateConstructorUsedError;
  bool get isAvailable => throw _privateConstructorUsedError;
  bool get isPriceReduced => throw _privateConstructorUsedError;

  /// Create a copy of CarCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CarCardModelCopyWith<CarCardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarCardModelCopyWith<$Res> {
  factory $CarCardModelCopyWith(
          CarCardModel value, $Res Function(CarCardModel) then) =
      _$CarCardModelCopyWithImpl<$Res, CarCardModel>;
  @useResult
  $Res call(
      {String imageUrl,
      String title,
      String subtitle,
      String specs,
      double price,
      double monthlyPayment,
      bool isAvailable,
      bool isPriceReduced});
}

/// @nodoc
class _$CarCardModelCopyWithImpl<$Res, $Val extends CarCardModel>
    implements $CarCardModelCopyWith<$Res> {
  _$CarCardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CarCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imageUrl = null,
    Object? title = null,
    Object? subtitle = null,
    Object? specs = null,
    Object? price = null,
    Object? monthlyPayment = null,
    Object? isAvailable = null,
    Object? isPriceReduced = null,
  }) {
    return _then(_value.copyWith(
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      specs: null == specs
          ? _value.specs
          : specs // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyPayment: null == monthlyPayment
          ? _value.monthlyPayment
          : monthlyPayment // ignore: cast_nullable_to_non_nullable
              as double,
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
      isPriceReduced: null == isPriceReduced
          ? _value.isPriceReduced
          : isPriceReduced // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CarCardModelImplCopyWith<$Res>
    implements $CarCardModelCopyWith<$Res> {
  factory _$$CarCardModelImplCopyWith(
          _$CarCardModelImpl value, $Res Function(_$CarCardModelImpl) then) =
      __$$CarCardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String imageUrl,
      String title,
      String subtitle,
      String specs,
      double price,
      double monthlyPayment,
      bool isAvailable,
      bool isPriceReduced});
}

/// @nodoc
class __$$CarCardModelImplCopyWithImpl<$Res>
    extends _$CarCardModelCopyWithImpl<$Res, _$CarCardModelImpl>
    implements _$$CarCardModelImplCopyWith<$Res> {
  __$$CarCardModelImplCopyWithImpl(
      _$CarCardModelImpl _value, $Res Function(_$CarCardModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CarCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imageUrl = null,
    Object? title = null,
    Object? subtitle = null,
    Object? specs = null,
    Object? price = null,
    Object? monthlyPayment = null,
    Object? isAvailable = null,
    Object? isPriceReduced = null,
  }) {
    return _then(_$CarCardModelImpl(
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      specs: null == specs
          ? _value.specs
          : specs // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyPayment: null == monthlyPayment
          ? _value.monthlyPayment
          : monthlyPayment // ignore: cast_nullable_to_non_nullable
              as double,
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
      isPriceReduced: null == isPriceReduced
          ? _value.isPriceReduced
          : isPriceReduced // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$CarCardModelImpl implements _CarCardModel {
  const _$CarCardModelImpl(
      {required this.imageUrl,
      required this.title,
      required this.subtitle,
      required this.specs,
      required this.price,
      required this.monthlyPayment,
      this.isAvailable = true,
      this.isPriceReduced = false});

  @override
  final String imageUrl;
  @override
  final String title;
  @override
  final String subtitle;
  @override
  final String specs;
  @override
  final double price;
  @override
  final double monthlyPayment;
  @override
  @JsonKey()
  final bool isAvailable;
  @override
  @JsonKey()
  final bool isPriceReduced;

  @override
  String toString() {
    return 'CarCardModel(imageUrl: $imageUrl, title: $title, subtitle: $subtitle, specs: $specs, price: $price, monthlyPayment: $monthlyPayment, isAvailable: $isAvailable, isPriceReduced: $isPriceReduced)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarCardModelImpl &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            (identical(other.specs, specs) || other.specs == specs) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.monthlyPayment, monthlyPayment) ||
                other.monthlyPayment == monthlyPayment) &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable) &&
            (identical(other.isPriceReduced, isPriceReduced) ||
                other.isPriceReduced == isPriceReduced));
  }

  @override
  int get hashCode => Object.hash(runtimeType, imageUrl, title, subtitle, specs,
      price, monthlyPayment, isAvailable, isPriceReduced);

  /// Create a copy of CarCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CarCardModelImplCopyWith<_$CarCardModelImpl> get copyWith =>
      __$$CarCardModelImplCopyWithImpl<_$CarCardModelImpl>(this, _$identity);
}

abstract class _CarCardModel implements CarCardModel {
  const factory _CarCardModel(
      {required final String imageUrl,
      required final String title,
      required final String subtitle,
      required final String specs,
      required final double price,
      required final double monthlyPayment,
      final bool isAvailable,
      final bool isPriceReduced}) = _$CarCardModelImpl;

  @override
  String get imageUrl;
  @override
  String get title;
  @override
  String get subtitle;
  @override
  String get specs;
  @override
  double get price;
  @override
  double get monthlyPayment;
  @override
  bool get isAvailable;
  @override
  bool get isPriceReduced;

  /// Create a copy of CarCardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CarCardModelImplCopyWith<_$CarCardModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
