// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_center_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ServiceCenterModel _$ServiceCenterModelFromJson(Map<String, dynamic> json) {
  return _ServiceCenterModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceCenterModel {
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;

  /// Serializes this ServiceCenterModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ServiceCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceCenterModelCopyWith<ServiceCenterModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceCenterModelCopyWith<$Res> {
  factory $ServiceCenterModelCopyWith(
          ServiceCenterModel value, $Res Function(ServiceCenterModel) then) =
      _$ServiceCenterModelCopyWithImpl<$Res, ServiceCenterModel>;
  @useResult
  $Res call({String name, String address, String phone});
}

/// @nodoc
class _$ServiceCenterModelCopyWithImpl<$Res, $Val extends ServiceCenterModel>
    implements $ServiceCenterModelCopyWith<$Res> {
  _$ServiceCenterModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? phone = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ServiceCenterModelImplCopyWith<$Res>
    implements $ServiceCenterModelCopyWith<$Res> {
  factory _$$ServiceCenterModelImplCopyWith(_$ServiceCenterModelImpl value,
          $Res Function(_$ServiceCenterModelImpl) then) =
      __$$ServiceCenterModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String address, String phone});
}

/// @nodoc
class __$$ServiceCenterModelImplCopyWithImpl<$Res>
    extends _$ServiceCenterModelCopyWithImpl<$Res, _$ServiceCenterModelImpl>
    implements _$$ServiceCenterModelImplCopyWith<$Res> {
  __$$ServiceCenterModelImplCopyWithImpl(_$ServiceCenterModelImpl _value,
      $Res Function(_$ServiceCenterModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServiceCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? address = null,
    Object? phone = null,
  }) {
    return _then(_$ServiceCenterModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceCenterModelImpl implements _ServiceCenterModel {
  const _$ServiceCenterModelImpl(
      {required this.name, required this.address, required this.phone});

  factory _$ServiceCenterModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceCenterModelImplFromJson(json);

  @override
  final String name;
  @override
  final String address;
  @override
  final String phone;

  @override
  String toString() {
    return 'ServiceCenterModel(name: $name, address: $address, phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceCenterModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, address, phone);

  /// Create a copy of ServiceCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceCenterModelImplCopyWith<_$ServiceCenterModelImpl> get copyWith =>
      __$$ServiceCenterModelImplCopyWithImpl<_$ServiceCenterModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceCenterModelImplToJson(
      this,
    );
  }
}

abstract class _ServiceCenterModel implements ServiceCenterModel {
  const factory _ServiceCenterModel(
      {required final String name,
      required final String address,
      required final String phone}) = _$ServiceCenterModelImpl;

  factory _ServiceCenterModel.fromJson(Map<String, dynamic> json) =
      _$ServiceCenterModelImpl.fromJson;

  @override
  String get name;
  @override
  String get address;
  @override
  String get phone;

  /// Create a copy of ServiceCenterModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceCenterModelImplCopyWith<_$ServiceCenterModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
