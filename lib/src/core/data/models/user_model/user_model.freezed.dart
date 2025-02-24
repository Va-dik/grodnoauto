// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'otchestvo')
  String get patronymic => throw _privateConstructorUsedError;
  @JsonKey(name: 'birthdate')
  String get birthDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'gender')
  String get gender => throw _privateConstructorUsedError;
  @JsonKey(name: 'country')
  String get country => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone')
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'discountUser')
  int get discountUser => throw _privateConstructorUsedError;
  @JsonKey(name: 'discountMoney')
  int get discountMoney => throw _privateConstructorUsedError;
  @JsonKey(name: 'discountNumber')
  int? get discountNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'email_verified_at')
  String? get emailVerifiedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'role')
  String get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'email_verification_code')
  String? get emailVerificationCode => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'first_name') String name,
      @JsonKey(name: 'name') String lastName,
      @JsonKey(name: 'otchestvo') String patronymic,
      @JsonKey(name: 'birthdate') String birthDate,
      @JsonKey(name: 'gender') String gender,
      @JsonKey(name: 'country') String country,
      @JsonKey(name: 'phone') String phone,
      @JsonKey(name: 'email') String email,
      @JsonKey(name: 'discountUser') int discountUser,
      @JsonKey(name: 'discountMoney') int discountMoney,
      @JsonKey(name: 'discountNumber') int? discountNumber,
      @JsonKey(name: 'email_verified_at') String? emailVerifiedAt,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt,
      @JsonKey(name: 'role') String role,
      @JsonKey(name: 'email_verification_code') String? emailVerificationCode});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? lastName = null,
    Object? patronymic = null,
    Object? birthDate = null,
    Object? gender = null,
    Object? country = null,
    Object? phone = null,
    Object? email = null,
    Object? discountUser = null,
    Object? discountMoney = null,
    Object? discountNumber = freezed,
    Object? emailVerifiedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? role = null,
    Object? emailVerificationCode = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      patronymic: null == patronymic
          ? _value.patronymic
          : patronymic // ignore: cast_nullable_to_non_nullable
              as String,
      birthDate: null == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      discountUser: null == discountUser
          ? _value.discountUser
          : discountUser // ignore: cast_nullable_to_non_nullable
              as int,
      discountMoney: null == discountMoney
          ? _value.discountMoney
          : discountMoney // ignore: cast_nullable_to_non_nullable
              as int,
      discountNumber: freezed == discountNumber
          ? _value.discountNumber
          : discountNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      emailVerificationCode: freezed == emailVerificationCode
          ? _value.emailVerificationCode
          : emailVerificationCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'first_name') String name,
      @JsonKey(name: 'name') String lastName,
      @JsonKey(name: 'otchestvo') String patronymic,
      @JsonKey(name: 'birthdate') String birthDate,
      @JsonKey(name: 'gender') String gender,
      @JsonKey(name: 'country') String country,
      @JsonKey(name: 'phone') String phone,
      @JsonKey(name: 'email') String email,
      @JsonKey(name: 'discountUser') int discountUser,
      @JsonKey(name: 'discountMoney') int discountMoney,
      @JsonKey(name: 'discountNumber') int? discountNumber,
      @JsonKey(name: 'email_verified_at') String? emailVerifiedAt,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt,
      @JsonKey(name: 'role') String role,
      @JsonKey(name: 'email_verification_code') String? emailVerificationCode});
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? lastName = null,
    Object? patronymic = null,
    Object? birthDate = null,
    Object? gender = null,
    Object? country = null,
    Object? phone = null,
    Object? email = null,
    Object? discountUser = null,
    Object? discountMoney = null,
    Object? discountNumber = freezed,
    Object? emailVerifiedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? role = null,
    Object? emailVerificationCode = freezed,
  }) {
    return _then(_$UserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      patronymic: null == patronymic
          ? _value.patronymic
          : patronymic // ignore: cast_nullable_to_non_nullable
              as String,
      birthDate: null == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      discountUser: null == discountUser
          ? _value.discountUser
          : discountUser // ignore: cast_nullable_to_non_nullable
              as int,
      discountMoney: null == discountMoney
          ? _value.discountMoney
          : discountMoney // ignore: cast_nullable_to_non_nullable
              as int,
      discountNumber: freezed == discountNumber
          ? _value.discountNumber
          : discountNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      emailVerificationCode: freezed == emailVerificationCode
          ? _value.emailVerificationCode
          : emailVerificationCode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl implements _UserModel {
  const _$UserModelImpl(
      {@JsonKey(name: 'id') required this.id,
      @JsonKey(name: 'first_name') required this.name,
      @JsonKey(name: 'name') required this.lastName,
      @JsonKey(name: 'otchestvo') required this.patronymic,
      @JsonKey(name: 'birthdate') required this.birthDate,
      @JsonKey(name: 'gender') required this.gender,
      @JsonKey(name: 'country') required this.country,
      @JsonKey(name: 'phone') required this.phone,
      @JsonKey(name: 'email') required this.email,
      @JsonKey(name: 'discountUser') required this.discountUser,
      @JsonKey(name: 'discountMoney') required this.discountMoney,
      @JsonKey(name: 'discountNumber') this.discountNumber,
      @JsonKey(name: 'email_verified_at') this.emailVerifiedAt,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'role') required this.role,
      @JsonKey(name: 'email_verification_code') this.emailVerificationCode});

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int id;
  @override
  @JsonKey(name: 'first_name')
  final String name;
  @override
  @JsonKey(name: 'name')
  final String lastName;
  @override
  @JsonKey(name: 'otchestvo')
  final String patronymic;
  @override
  @JsonKey(name: 'birthdate')
  final String birthDate;
  @override
  @JsonKey(name: 'gender')
  final String gender;
  @override
  @JsonKey(name: 'country')
  final String country;
  @override
  @JsonKey(name: 'phone')
  final String phone;
  @override
  @JsonKey(name: 'email')
  final String email;
  @override
  @JsonKey(name: 'discountUser')
  final int discountUser;
  @override
  @JsonKey(name: 'discountMoney')
  final int discountMoney;
  @override
  @JsonKey(name: 'discountNumber')
  final int? discountNumber;
  @override
  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  @override
  @JsonKey(name: 'role')
  final String role;
  @override
  @JsonKey(name: 'email_verification_code')
  final String? emailVerificationCode;

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, lastName: $lastName, patronymic: $patronymic, birthDate: $birthDate, gender: $gender, country: $country, phone: $phone, email: $email, discountUser: $discountUser, discountMoney: $discountMoney, discountNumber: $discountNumber, emailVerifiedAt: $emailVerifiedAt, createdAt: $createdAt, updatedAt: $updatedAt, role: $role, emailVerificationCode: $emailVerificationCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.patronymic, patronymic) ||
                other.patronymic == patronymic) &&
            (identical(other.birthDate, birthDate) ||
                other.birthDate == birthDate) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.discountUser, discountUser) ||
                other.discountUser == discountUser) &&
            (identical(other.discountMoney, discountMoney) ||
                other.discountMoney == discountMoney) &&
            (identical(other.discountNumber, discountNumber) ||
                other.discountNumber == discountNumber) &&
            (identical(other.emailVerifiedAt, emailVerifiedAt) ||
                other.emailVerifiedAt == emailVerifiedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.emailVerificationCode, emailVerificationCode) ||
                other.emailVerificationCode == emailVerificationCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      lastName,
      patronymic,
      birthDate,
      gender,
      country,
      phone,
      email,
      discountUser,
      discountMoney,
      discountNumber,
      emailVerifiedAt,
      createdAt,
      updatedAt,
      role,
      emailVerificationCode);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel(
      {@JsonKey(name: 'id') required final int id,
      @JsonKey(name: 'first_name') required final String name,
      @JsonKey(name: 'name') required final String lastName,
      @JsonKey(name: 'otchestvo') required final String patronymic,
      @JsonKey(name: 'birthdate') required final String birthDate,
      @JsonKey(name: 'gender') required final String gender,
      @JsonKey(name: 'country') required final String country,
      @JsonKey(name: 'phone') required final String phone,
      @JsonKey(name: 'email') required final String email,
      @JsonKey(name: 'discountUser') required final int discountUser,
      @JsonKey(name: 'discountMoney') required final int discountMoney,
      @JsonKey(name: 'discountNumber') final int? discountNumber,
      @JsonKey(name: 'email_verified_at') final String? emailVerifiedAt,
      @JsonKey(name: 'created_at') required final String createdAt,
      @JsonKey(name: 'updated_at') required final String updatedAt,
      @JsonKey(name: 'role') required final String role,
      @JsonKey(name: 'email_verification_code')
      final String? emailVerificationCode}) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int get id;
  @override
  @JsonKey(name: 'first_name')
  String get name;
  @override
  @JsonKey(name: 'name')
  String get lastName;
  @override
  @JsonKey(name: 'otchestvo')
  String get patronymic;
  @override
  @JsonKey(name: 'birthdate')
  String get birthDate;
  @override
  @JsonKey(name: 'gender')
  String get gender;
  @override
  @JsonKey(name: 'country')
  String get country;
  @override
  @JsonKey(name: 'phone')
  String get phone;
  @override
  @JsonKey(name: 'email')
  String get email;
  @override
  @JsonKey(name: 'discountUser')
  int get discountUser;
  @override
  @JsonKey(name: 'discountMoney')
  int get discountMoney;
  @override
  @JsonKey(name: 'discountNumber')
  int? get discountNumber;
  @override
  @JsonKey(name: 'email_verified_at')
  String? get emailVerifiedAt;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String get updatedAt;
  @override
  @JsonKey(name: 'role')
  String get role;
  @override
  @JsonKey(name: 'email_verification_code')
  String? get emailVerificationCode;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
