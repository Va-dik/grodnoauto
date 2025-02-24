// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jwt_token_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$JwtTokenModel {
  String get accessToken => throw _privateConstructorUsedError;
  int get expiresIn => throw _privateConstructorUsedError;

  /// Create a copy of JwtTokenModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JwtTokenModelCopyWith<JwtTokenModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JwtTokenModelCopyWith<$Res> {
  factory $JwtTokenModelCopyWith(
          JwtTokenModel value, $Res Function(JwtTokenModel) then) =
      _$JwtTokenModelCopyWithImpl<$Res, JwtTokenModel>;
  @useResult
  $Res call({String accessToken, int expiresIn});
}

/// @nodoc
class _$JwtTokenModelCopyWithImpl<$Res, $Val extends JwtTokenModel>
    implements $JwtTokenModelCopyWith<$Res> {
  _$JwtTokenModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JwtTokenModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? expiresIn = null,
  }) {
    return _then(_value.copyWith(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$JwtTokenModelImplCopyWith<$Res>
    implements $JwtTokenModelCopyWith<$Res> {
  factory _$$JwtTokenModelImplCopyWith(
          _$JwtTokenModelImpl value, $Res Function(_$JwtTokenModelImpl) then) =
      __$$JwtTokenModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String accessToken, int expiresIn});
}

/// @nodoc
class __$$JwtTokenModelImplCopyWithImpl<$Res>
    extends _$JwtTokenModelCopyWithImpl<$Res, _$JwtTokenModelImpl>
    implements _$$JwtTokenModelImplCopyWith<$Res> {
  __$$JwtTokenModelImplCopyWithImpl(
      _$JwtTokenModelImpl _value, $Res Function(_$JwtTokenModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of JwtTokenModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? expiresIn = null,
  }) {
    return _then(_$JwtTokenModelImpl(
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$JwtTokenModelImpl extends _JwtTokenModel {
  const _$JwtTokenModelImpl({required this.accessToken, this.expiresIn = 21600})
      : super._();

  @override
  final String accessToken;
  @override
  @JsonKey()
  final int expiresIn;

  @override
  String toString() {
    return 'JwtTokenModel(accessToken: $accessToken, expiresIn: $expiresIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JwtTokenModelImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.expiresIn, expiresIn) ||
                other.expiresIn == expiresIn));
  }

  @override
  int get hashCode => Object.hash(runtimeType, accessToken, expiresIn);

  /// Create a copy of JwtTokenModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JwtTokenModelImplCopyWith<_$JwtTokenModelImpl> get copyWith =>
      __$$JwtTokenModelImplCopyWithImpl<_$JwtTokenModelImpl>(this, _$identity);
}

abstract class _JwtTokenModel extends JwtTokenModel {
  const factory _JwtTokenModel(
      {required final String accessToken,
      final int expiresIn}) = _$JwtTokenModelImpl;
  const _JwtTokenModel._() : super._();

  @override
  String get accessToken;
  @override
  int get expiresIn;

  /// Create a copy of JwtTokenModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JwtTokenModelImplCopyWith<_$JwtTokenModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
