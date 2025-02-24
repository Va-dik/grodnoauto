// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_dialog_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MessageDialogModel {
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String title, String description) success,
    required TResult Function(String title, String description) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String title, String description)? success,
    TResult? Function(String title, String description)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String title, String description)? success,
    TResult Function(String title, String description)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MessageDialogSuccessModel value) success,
    required TResult Function(_MessageDialogErrorModel value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MessageDialogSuccessModel value)? success,
    TResult? Function(_MessageDialogErrorModel value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MessageDialogSuccessModel value)? success,
    TResult Function(_MessageDialogErrorModel value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MessageDialogModelCopyWith<MessageDialogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageDialogModelCopyWith<$Res> {
  factory $MessageDialogModelCopyWith(
          MessageDialogModel value, $Res Function(MessageDialogModel) then) =
      _$MessageDialogModelCopyWithImpl<$Res, MessageDialogModel>;
  @useResult
  $Res call({String title, String description});
}

/// @nodoc
class _$MessageDialogModelCopyWithImpl<$Res, $Val extends MessageDialogModel>
    implements $MessageDialogModelCopyWith<$Res> {
  _$MessageDialogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageDialogSuccessModelImplCopyWith<$Res>
    implements $MessageDialogModelCopyWith<$Res> {
  factory _$$MessageDialogSuccessModelImplCopyWith(
          _$MessageDialogSuccessModelImpl value,
          $Res Function(_$MessageDialogSuccessModelImpl) then) =
      __$$MessageDialogSuccessModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String description});
}

/// @nodoc
class __$$MessageDialogSuccessModelImplCopyWithImpl<$Res>
    extends _$MessageDialogModelCopyWithImpl<$Res,
        _$MessageDialogSuccessModelImpl>
    implements _$$MessageDialogSuccessModelImplCopyWith<$Res> {
  __$$MessageDialogSuccessModelImplCopyWithImpl(
      _$MessageDialogSuccessModelImpl _value,
      $Res Function(_$MessageDialogSuccessModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
  }) {
    return _then(_$MessageDialogSuccessModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$MessageDialogSuccessModelImpl implements _MessageDialogSuccessModel {
  const _$MessageDialogSuccessModelImpl(
      {this.title = 'Успех', required this.description});

  @override
  @JsonKey()
  final String title;
  @override
  final String description;

  @override
  String toString() {
    return 'MessageDialogModel.success(title: $title, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageDialogSuccessModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title, description);

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageDialogSuccessModelImplCopyWith<_$MessageDialogSuccessModelImpl>
      get copyWith => __$$MessageDialogSuccessModelImplCopyWithImpl<
          _$MessageDialogSuccessModelImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String title, String description) success,
    required TResult Function(String title, String description) error,
  }) {
    return success(title, description);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String title, String description)? success,
    TResult? Function(String title, String description)? error,
  }) {
    return success?.call(title, description);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String title, String description)? success,
    TResult Function(String title, String description)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(title, description);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MessageDialogSuccessModel value) success,
    required TResult Function(_MessageDialogErrorModel value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MessageDialogSuccessModel value)? success,
    TResult? Function(_MessageDialogErrorModel value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MessageDialogSuccessModel value)? success,
    TResult Function(_MessageDialogErrorModel value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class _MessageDialogSuccessModel implements MessageDialogModel {
  const factory _MessageDialogSuccessModel(
      {final String title,
      required final String description}) = _$MessageDialogSuccessModelImpl;

  @override
  String get title;
  @override
  String get description;

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MessageDialogSuccessModelImplCopyWith<_$MessageDialogSuccessModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MessageDialogErrorModelImplCopyWith<$Res>
    implements $MessageDialogModelCopyWith<$Res> {
  factory _$$MessageDialogErrorModelImplCopyWith(
          _$MessageDialogErrorModelImpl value,
          $Res Function(_$MessageDialogErrorModelImpl) then) =
      __$$MessageDialogErrorModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String description});
}

/// @nodoc
class __$$MessageDialogErrorModelImplCopyWithImpl<$Res>
    extends _$MessageDialogModelCopyWithImpl<$Res,
        _$MessageDialogErrorModelImpl>
    implements _$$MessageDialogErrorModelImplCopyWith<$Res> {
  __$$MessageDialogErrorModelImplCopyWithImpl(
      _$MessageDialogErrorModelImpl _value,
      $Res Function(_$MessageDialogErrorModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
  }) {
    return _then(_$MessageDialogErrorModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$MessageDialogErrorModelImpl implements _MessageDialogErrorModel {
  const _$MessageDialogErrorModelImpl(
      {this.title = 'Ошибка', required this.description});

  @override
  @JsonKey()
  final String title;
  @override
  final String description;

  @override
  String toString() {
    return 'MessageDialogModel.error(title: $title, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageDialogErrorModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title, description);

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageDialogErrorModelImplCopyWith<_$MessageDialogErrorModelImpl>
      get copyWith => __$$MessageDialogErrorModelImplCopyWithImpl<
          _$MessageDialogErrorModelImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String title, String description) success,
    required TResult Function(String title, String description) error,
  }) {
    return error(title, description);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String title, String description)? success,
    TResult? Function(String title, String description)? error,
  }) {
    return error?.call(title, description);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String title, String description)? success,
    TResult Function(String title, String description)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(title, description);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MessageDialogSuccessModel value) success,
    required TResult Function(_MessageDialogErrorModel value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MessageDialogSuccessModel value)? success,
    TResult? Function(_MessageDialogErrorModel value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MessageDialogSuccessModel value)? success,
    TResult Function(_MessageDialogErrorModel value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _MessageDialogErrorModel implements MessageDialogModel {
  const factory _MessageDialogErrorModel(
      {final String title,
      required final String description}) = _$MessageDialogErrorModelImpl;

  @override
  String get title;
  @override
  String get description;

  /// Create a copy of MessageDialogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MessageDialogErrorModelImplCopyWith<_$MessageDialogErrorModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
