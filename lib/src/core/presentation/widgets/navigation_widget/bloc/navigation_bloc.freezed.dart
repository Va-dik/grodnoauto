// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NavigationEvent {
  int get pageIndex => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int pageIndex) changePage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int pageIndex)? changePage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int pageIndex)? changePage,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_NavigationEventGetNavigationItems value)
        changePage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_NavigationEventGetNavigationItems value)? changePage,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_NavigationEventGetNavigationItems value)? changePage,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of NavigationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NavigationEventCopyWith<NavigationEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NavigationEventCopyWith<$Res> {
  factory $NavigationEventCopyWith(
          NavigationEvent value, $Res Function(NavigationEvent) then) =
      _$NavigationEventCopyWithImpl<$Res, NavigationEvent>;
  @useResult
  $Res call({int pageIndex});
}

/// @nodoc
class _$NavigationEventCopyWithImpl<$Res, $Val extends NavigationEvent>
    implements $NavigationEventCopyWith<$Res> {
  _$NavigationEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NavigationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageIndex = null,
  }) {
    return _then(_value.copyWith(
      pageIndex: null == pageIndex
          ? _value.pageIndex
          : pageIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NavigationEventGetNavigationItemsImplCopyWith<$Res>
    implements $NavigationEventCopyWith<$Res> {
  factory _$$NavigationEventGetNavigationItemsImplCopyWith(
          _$NavigationEventGetNavigationItemsImpl value,
          $Res Function(_$NavigationEventGetNavigationItemsImpl) then) =
      __$$NavigationEventGetNavigationItemsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int pageIndex});
}

/// @nodoc
class __$$NavigationEventGetNavigationItemsImplCopyWithImpl<$Res>
    extends _$NavigationEventCopyWithImpl<$Res,
        _$NavigationEventGetNavigationItemsImpl>
    implements _$$NavigationEventGetNavigationItemsImplCopyWith<$Res> {
  __$$NavigationEventGetNavigationItemsImplCopyWithImpl(
      _$NavigationEventGetNavigationItemsImpl _value,
      $Res Function(_$NavigationEventGetNavigationItemsImpl) _then)
      : super(_value, _then);

  /// Create a copy of NavigationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageIndex = null,
  }) {
    return _then(_$NavigationEventGetNavigationItemsImpl(
      pageIndex: null == pageIndex
          ? _value.pageIndex
          : pageIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$NavigationEventGetNavigationItemsImpl
    implements _NavigationEventGetNavigationItems {
  const _$NavigationEventGetNavigationItemsImpl({required this.pageIndex});

  @override
  final int pageIndex;

  @override
  String toString() {
    return 'NavigationEvent.changePage(pageIndex: $pageIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavigationEventGetNavigationItemsImpl &&
            (identical(other.pageIndex, pageIndex) ||
                other.pageIndex == pageIndex));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pageIndex);

  /// Create a copy of NavigationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NavigationEventGetNavigationItemsImplCopyWith<
          _$NavigationEventGetNavigationItemsImpl>
      get copyWith => __$$NavigationEventGetNavigationItemsImplCopyWithImpl<
          _$NavigationEventGetNavigationItemsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int pageIndex) changePage,
  }) {
    return changePage(pageIndex);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int pageIndex)? changePage,
  }) {
    return changePage?.call(pageIndex);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int pageIndex)? changePage,
    required TResult orElse(),
  }) {
    if (changePage != null) {
      return changePage(pageIndex);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_NavigationEventGetNavigationItems value)
        changePage,
  }) {
    return changePage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_NavigationEventGetNavigationItems value)? changePage,
  }) {
    return changePage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_NavigationEventGetNavigationItems value)? changePage,
    required TResult orElse(),
  }) {
    if (changePage != null) {
      return changePage(this);
    }
    return orElse();
  }
}

abstract class _NavigationEventGetNavigationItems implements NavigationEvent {
  const factory _NavigationEventGetNavigationItems(
      {required final int pageIndex}) = _$NavigationEventGetNavigationItemsImpl;

  @override
  int get pageIndex;

  /// Create a copy of NavigationEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NavigationEventGetNavigationItemsImplCopyWith<
          _$NavigationEventGetNavigationItemsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$NavigationState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(NavigationModel navigation) ready,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(NavigationModel navigation)? ready,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(NavigationModel navigation)? ready,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_NavigationStateInitial value) initial,
    required TResult Function(_NavigationStateReady value) ready,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_NavigationStateInitial value)? initial,
    TResult? Function(_NavigationStateReady value)? ready,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_NavigationStateInitial value)? initial,
    TResult Function(_NavigationStateReady value)? ready,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NavigationStateCopyWith<$Res> {
  factory $NavigationStateCopyWith(
          NavigationState value, $Res Function(NavigationState) then) =
      _$NavigationStateCopyWithImpl<$Res, NavigationState>;
}

/// @nodoc
class _$NavigationStateCopyWithImpl<$Res, $Val extends NavigationState>
    implements $NavigationStateCopyWith<$Res> {
  _$NavigationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NavigationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$NavigationStateInitialImplCopyWith<$Res> {
  factory _$$NavigationStateInitialImplCopyWith(
          _$NavigationStateInitialImpl value,
          $Res Function(_$NavigationStateInitialImpl) then) =
      __$$NavigationStateInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NavigationStateInitialImplCopyWithImpl<$Res>
    extends _$NavigationStateCopyWithImpl<$Res, _$NavigationStateInitialImpl>
    implements _$$NavigationStateInitialImplCopyWith<$Res> {
  __$$NavigationStateInitialImplCopyWithImpl(
      _$NavigationStateInitialImpl _value,
      $Res Function(_$NavigationStateInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of NavigationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$NavigationStateInitialImpl implements _NavigationStateInitial {
  const _$NavigationStateInitialImpl();

  @override
  String toString() {
    return 'NavigationState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavigationStateInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(NavigationModel navigation) ready,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(NavigationModel navigation)? ready,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(NavigationModel navigation)? ready,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_NavigationStateInitial value) initial,
    required TResult Function(_NavigationStateReady value) ready,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_NavigationStateInitial value)? initial,
    TResult? Function(_NavigationStateReady value)? ready,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_NavigationStateInitial value)? initial,
    TResult Function(_NavigationStateReady value)? ready,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _NavigationStateInitial implements NavigationState {
  const factory _NavigationStateInitial() = _$NavigationStateInitialImpl;
}

/// @nodoc
abstract class _$$NavigationStateReadyImplCopyWith<$Res> {
  factory _$$NavigationStateReadyImplCopyWith(_$NavigationStateReadyImpl value,
          $Res Function(_$NavigationStateReadyImpl) then) =
      __$$NavigationStateReadyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({NavigationModel navigation});

  $NavigationModelCopyWith<$Res> get navigation;
}

/// @nodoc
class __$$NavigationStateReadyImplCopyWithImpl<$Res>
    extends _$NavigationStateCopyWithImpl<$Res, _$NavigationStateReadyImpl>
    implements _$$NavigationStateReadyImplCopyWith<$Res> {
  __$$NavigationStateReadyImplCopyWithImpl(_$NavigationStateReadyImpl _value,
      $Res Function(_$NavigationStateReadyImpl) _then)
      : super(_value, _then);

  /// Create a copy of NavigationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? navigation = null,
  }) {
    return _then(_$NavigationStateReadyImpl(
      navigation: null == navigation
          ? _value.navigation
          : navigation // ignore: cast_nullable_to_non_nullable
              as NavigationModel,
    ));
  }

  /// Create a copy of NavigationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NavigationModelCopyWith<$Res> get navigation {
    return $NavigationModelCopyWith<$Res>(_value.navigation, (value) {
      return _then(_value.copyWith(navigation: value));
    });
  }
}

/// @nodoc

class _$NavigationStateReadyImpl implements _NavigationStateReady {
  const _$NavigationStateReadyImpl({required this.navigation});

  @override
  final NavigationModel navigation;

  @override
  String toString() {
    return 'NavigationState.ready(navigation: $navigation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NavigationStateReadyImpl &&
            (identical(other.navigation, navigation) ||
                other.navigation == navigation));
  }

  @override
  int get hashCode => Object.hash(runtimeType, navigation);

  /// Create a copy of NavigationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NavigationStateReadyImplCopyWith<_$NavigationStateReadyImpl>
      get copyWith =>
          __$$NavigationStateReadyImplCopyWithImpl<_$NavigationStateReadyImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(NavigationModel navigation) ready,
  }) {
    return ready(navigation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(NavigationModel navigation)? ready,
  }) {
    return ready?.call(navigation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(NavigationModel navigation)? ready,
    required TResult orElse(),
  }) {
    if (ready != null) {
      return ready(navigation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_NavigationStateInitial value) initial,
    required TResult Function(_NavigationStateReady value) ready,
  }) {
    return ready(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_NavigationStateInitial value)? initial,
    TResult? Function(_NavigationStateReady value)? ready,
  }) {
    return ready?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_NavigationStateInitial value)? initial,
    TResult Function(_NavigationStateReady value)? ready,
    required TResult orElse(),
  }) {
    if (ready != null) {
      return ready(this);
    }
    return orElse();
  }
}

abstract class _NavigationStateReady implements NavigationState {
  const factory _NavigationStateReady(
      {required final NavigationModel navigation}) = _$NavigationStateReadyImpl;

  NavigationModel get navigation;

  /// Create a copy of NavigationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NavigationStateReadyImplCopyWith<_$NavigationStateReadyImpl>
      get copyWith => throw _privateConstructorUsedError;
}
