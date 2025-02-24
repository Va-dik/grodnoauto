// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NavigationModel {
  int get currentPage => throw _privateConstructorUsedError;

  /// Create a copy of NavigationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NavigationModelCopyWith<NavigationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NavigationModelCopyWith<$Res> {
  factory $NavigationModelCopyWith(
          NavigationModel value, $Res Function(NavigationModel) then) =
      _$NavigationModelCopyWithImpl<$Res, NavigationModel>;
  @useResult
  $Res call({int currentPage});
}

/// @nodoc
class _$NavigationModelCopyWithImpl<$Res, $Val extends NavigationModel>
    implements $NavigationModelCopyWith<$Res> {
  _$NavigationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NavigationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = null,
  }) {
    return _then(_value.copyWith(
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NavigationModelImplCopyWith<$Res>
    implements $NavigationModelCopyWith<$Res> {
  factory _$$NavigationModelImplCopyWith(_$NavigationModelImpl value,
          $Res Function(_$NavigationModelImpl) then) =
      __$$NavigationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int currentPage});
}

/// @nodoc
class __$$NavigationModelImplCopyWithImpl<$Res>
    extends _$NavigationModelCopyWithImpl<$Res, _$NavigationModelImpl>
    implements _$$NavigationModelImplCopyWith<$Res> {
  __$$NavigationModelImplCopyWithImpl(
      _$NavigationModelImpl _value, $Res Function(_$NavigationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of NavigationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = null,
  }) {
    return _then(_$NavigationModelImpl(
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$NavigationModelImpl implements _NavigationModel {
  const _$NavigationModelImpl({this.currentPage = 0});

  @override
  @JsonKey()
  final int currentPage;

  @override
  String toString() {
    return 'NavigationModel(currentPage: $currentPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavigationModelImpl &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentPage);

  /// Create a copy of NavigationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NavigationModelImplCopyWith<_$NavigationModelImpl> get copyWith =>
      __$$NavigationModelImplCopyWithImpl<_$NavigationModelImpl>(
          this, _$identity);
}

abstract class _NavigationModel implements NavigationModel {
  const factory _NavigationModel({final int currentPage}) =
      _$NavigationModelImpl;

  @override
  int get currentPage;

  /// Create a copy of NavigationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NavigationModelImplCopyWith<_$NavigationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
