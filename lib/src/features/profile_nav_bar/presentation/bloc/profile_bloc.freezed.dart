// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProfileEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileEventCopyWith<$Res> {
  factory $ProfileEventCopyWith(
          ProfileEvent value, $Res Function(ProfileEvent) then) =
      _$ProfileEventCopyWithImpl<$Res, ProfileEvent>;
}

/// @nodoc
class _$ProfileEventCopyWithImpl<$Res, $Val extends ProfileEvent>
    implements $ProfileEventCopyWith<$Res> {
  _$ProfileEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'ProfileEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements ProfileEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
mixin _$ProfileState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileStateCopyWith<$Res> {
  factory $ProfileStateCopyWith(
          ProfileState value, $Res Function(ProfileState) then) =
      _$ProfileStateCopyWithImpl<$Res, ProfileState>;
}

/// @nodoc
class _$ProfileStateCopyWithImpl<$Res, $Val extends ProfileState>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$MainStateImplCopyWith<$Res> {
  factory _$$MainStateImplCopyWith(
          _$MainStateImpl value, $Res Function(_$MainStateImpl) then) =
      __$$MainStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserModel user});

  $UserModelCopyWith<$Res> get user;
}

/// @nodoc
class __$$MainStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$MainStateImpl>
    implements _$$MainStateImplCopyWith<$Res> {
  __$$MainStateImplCopyWithImpl(
      _$MainStateImpl _value, $Res Function(_$MainStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$MainStateImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
    ));
  }

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get user {
    return $UserModelCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$MainStateImpl implements _MainState {
  const _$MainStateImpl({required this.user});

  @override
  final UserModel user;

  @override
  String toString() {
    return 'ProfileState.main(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MainStateImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MainStateImplCopyWith<_$MainStateImpl> get copyWith =>
      __$$MainStateImplCopyWithImpl<_$MainStateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return main(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return main?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (main != null) {
      return main(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return main(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return main?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (main != null) {
      return main(this);
    }
    return orElse();
  }
}

abstract class _MainState implements ProfileState {
  const factory _MainState({required final UserModel user}) = _$MainStateImpl;

  UserModel get user;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MainStateImplCopyWith<_$MainStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadingStateImplCopyWith<$Res> {
  factory _$$LoadingStateImplCopyWith(
          _$LoadingStateImpl value, $Res Function(_$LoadingStateImpl) then) =
      __$$LoadingStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$LoadingStateImpl>
    implements _$$LoadingStateImplCopyWith<$Res> {
  __$$LoadingStateImplCopyWithImpl(
      _$LoadingStateImpl _value, $Res Function(_$LoadingStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingStateImpl implements _LoadingState {
  const _$LoadingStateImpl();

  @override
  String toString() {
    return 'ProfileState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _LoadingState implements ProfileState {
  const factory _LoadingState() = _$LoadingStateImpl;
}

/// @nodoc
abstract class _$$ShowDialogStateImplCopyWith<$Res> {
  factory _$$ShowDialogStateImplCopyWith(_$ShowDialogStateImpl value,
          $Res Function(_$ShowDialogStateImpl) then) =
      __$$ShowDialogStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MessageDialogModel messageDialogModel});

  $MessageDialogModelCopyWith<$Res> get messageDialogModel;
}

/// @nodoc
class __$$ShowDialogStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$ShowDialogStateImpl>
    implements _$$ShowDialogStateImplCopyWith<$Res> {
  __$$ShowDialogStateImplCopyWithImpl(
      _$ShowDialogStateImpl _value, $Res Function(_$ShowDialogStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messageDialogModel = null,
  }) {
    return _then(_$ShowDialogStateImpl(
      messageDialogModel: null == messageDialogModel
          ? _value.messageDialogModel
          : messageDialogModel // ignore: cast_nullable_to_non_nullable
              as MessageDialogModel,
    ));
  }

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageDialogModelCopyWith<$Res> get messageDialogModel {
    return $MessageDialogModelCopyWith<$Res>(_value.messageDialogModel,
        (value) {
      return _then(_value.copyWith(messageDialogModel: value));
    });
  }
}

/// @nodoc

class _$ShowDialogStateImpl implements _ShowDialogState {
  const _$ShowDialogStateImpl({required this.messageDialogModel});

  @override
  final MessageDialogModel messageDialogModel;

  @override
  String toString() {
    return 'ProfileState.showDialog(messageDialogModel: $messageDialogModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShowDialogStateImpl &&
            (identical(other.messageDialogModel, messageDialogModel) ||
                other.messageDialogModel == messageDialogModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, messageDialogModel);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShowDialogStateImplCopyWith<_$ShowDialogStateImpl> get copyWith =>
      __$$ShowDialogStateImplCopyWithImpl<_$ShowDialogStateImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return showDialog(messageDialogModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return showDialog?.call(messageDialogModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (showDialog != null) {
      return showDialog(messageDialogModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return showDialog(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return showDialog?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (showDialog != null) {
      return showDialog(this);
    }
    return orElse();
  }
}

abstract class _ShowDialogState implements ProfileState {
  const factory _ShowDialogState(
          {required final MessageDialogModel messageDialogModel}) =
      _$ShowDialogStateImpl;

  MessageDialogModel get messageDialogModel;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShowDialogStateImplCopyWith<_$ShowDialogStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProfileStateImplCopyWith<$Res> {
  factory _$$ProfileStateImplCopyWith(
          _$ProfileStateImpl value, $Res Function(_$ProfileStateImpl) then) =
      __$$ProfileStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ProfileStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$ProfileStateImpl>
    implements _$$ProfileStateImplCopyWith<$Res> {
  __$$ProfileStateImplCopyWithImpl(
      _$ProfileStateImpl _value, $Res Function(_$ProfileStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ProfileStateImpl implements _ProfileState {
  const _$ProfileStateImpl();

  @override
  String toString() {
    return 'ProfileState.profile()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ProfileStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return profile();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return profile?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (profile != null) {
      return profile();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return profile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return profile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (profile != null) {
      return profile(this);
    }
    return orElse();
  }
}

abstract class _ProfileState implements ProfileState {
  const factory _ProfileState() = _$ProfileStateImpl;
}

/// @nodoc
abstract class _$$NotificationsStateImplCopyWith<$Res> {
  factory _$$NotificationsStateImplCopyWith(_$NotificationsStateImpl value,
          $Res Function(_$NotificationsStateImpl) then) =
      __$$NotificationsStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NotificationsStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$NotificationsStateImpl>
    implements _$$NotificationsStateImplCopyWith<$Res> {
  __$$NotificationsStateImplCopyWithImpl(_$NotificationsStateImpl _value,
      $Res Function(_$NotificationsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$NotificationsStateImpl implements _NotificationsState {
  const _$NotificationsStateImpl();

  @override
  String toString() {
    return 'ProfileState.notifications()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NotificationsStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return notifications();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return notifications?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (notifications != null) {
      return notifications();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return notifications(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return notifications?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (notifications != null) {
      return notifications(this);
    }
    return orElse();
  }
}

abstract class _NotificationsState implements ProfileState {
  const factory _NotificationsState() = _$NotificationsStateImpl;
}

/// @nodoc
abstract class _$$MyPointsStateImplCopyWith<$Res> {
  factory _$$MyPointsStateImplCopyWith(
          _$MyPointsStateImpl value, $Res Function(_$MyPointsStateImpl) then) =
      __$$MyPointsStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$MyPointsStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$MyPointsStateImpl>
    implements _$$MyPointsStateImplCopyWith<$Res> {
  __$$MyPointsStateImplCopyWithImpl(
      _$MyPointsStateImpl _value, $Res Function(_$MyPointsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$MyPointsStateImpl implements _MyPointsState {
  const _$MyPointsStateImpl();

  @override
  String toString() {
    return 'ProfileState.myPoints()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$MyPointsStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return myPoints();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return myPoints?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (myPoints != null) {
      return myPoints();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return myPoints(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return myPoints?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (myPoints != null) {
      return myPoints(this);
    }
    return orElse();
  }
}

abstract class _MyPointsState implements ProfileState {
  const factory _MyPointsState() = _$MyPointsStateImpl;
}

/// @nodoc
abstract class _$$CarGarageStateImplCopyWith<$Res> {
  factory _$$CarGarageStateImplCopyWith(_$CarGarageStateImpl value,
          $Res Function(_$CarGarageStateImpl) then) =
      __$$CarGarageStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CarGarageStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$CarGarageStateImpl>
    implements _$$CarGarageStateImplCopyWith<$Res> {
  __$$CarGarageStateImplCopyWithImpl(
      _$CarGarageStateImpl _value, $Res Function(_$CarGarageStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CarGarageStateImpl implements _CarGarageState {
  const _$CarGarageStateImpl();

  @override
  String toString() {
    return 'ProfileState.carGarage()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CarGarageStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return carGarage();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return carGarage?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (carGarage != null) {
      return carGarage();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return carGarage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return carGarage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (carGarage != null) {
      return carGarage(this);
    }
    return orElse();
  }
}

abstract class _CarGarageState implements ProfileState {
  const factory _CarGarageState() = _$CarGarageStateImpl;
}

/// @nodoc
abstract class _$$MyRequestsStateImplCopyWith<$Res> {
  factory _$$MyRequestsStateImplCopyWith(_$MyRequestsStateImpl value,
          $Res Function(_$MyRequestsStateImpl) then) =
      __$$MyRequestsStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$MyRequestsStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$MyRequestsStateImpl>
    implements _$$MyRequestsStateImplCopyWith<$Res> {
  __$$MyRequestsStateImplCopyWithImpl(
      _$MyRequestsStateImpl _value, $Res Function(_$MyRequestsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$MyRequestsStateImpl implements _MyRequestsState {
  const _$MyRequestsStateImpl();

  @override
  String toString() {
    return 'ProfileState.myRequests()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$MyRequestsStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return myRequests();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return myRequests?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (myRequests != null) {
      return myRequests();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return myRequests(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return myRequests?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (myRequests != null) {
      return myRequests(this);
    }
    return orElse();
  }
}

abstract class _MyRequestsState implements ProfileState {
  const factory _MyRequestsState() = _$MyRequestsStateImpl;
}

/// @nodoc
abstract class _$$EvaluateCarRepairStateImplCopyWith<$Res> {
  factory _$$EvaluateCarRepairStateImplCopyWith(
          _$EvaluateCarRepairStateImpl value,
          $Res Function(_$EvaluateCarRepairStateImpl) then) =
      __$$EvaluateCarRepairStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$EvaluateCarRepairStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$EvaluateCarRepairStateImpl>
    implements _$$EvaluateCarRepairStateImplCopyWith<$Res> {
  __$$EvaluateCarRepairStateImplCopyWithImpl(
      _$EvaluateCarRepairStateImpl _value,
      $Res Function(_$EvaluateCarRepairStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$EvaluateCarRepairStateImpl implements _EvaluateCarRepairState {
  const _$EvaluateCarRepairStateImpl();

  @override
  String toString() {
    return 'ProfileState.evaluateCarRepair()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EvaluateCarRepairStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return evaluateCarRepair();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return evaluateCarRepair?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (evaluateCarRepair != null) {
      return evaluateCarRepair();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return evaluateCarRepair(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return evaluateCarRepair?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (evaluateCarRepair != null) {
      return evaluateCarRepair(this);
    }
    return orElse();
  }
}

abstract class _EvaluateCarRepairState implements ProfileState {
  const factory _EvaluateCarRepairState() = _$EvaluateCarRepairStateImpl;
}

/// @nodoc
abstract class _$$SupportChatStateImplCopyWith<$Res> {
  factory _$$SupportChatStateImplCopyWith(_$SupportChatStateImpl value,
          $Res Function(_$SupportChatStateImpl) then) =
      __$$SupportChatStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SupportChatStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$SupportChatStateImpl>
    implements _$$SupportChatStateImplCopyWith<$Res> {
  __$$SupportChatStateImplCopyWithImpl(_$SupportChatStateImpl _value,
      $Res Function(_$SupportChatStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SupportChatStateImpl implements _SupportChatState {
  const _$SupportChatStateImpl();

  @override
  String toString() {
    return 'ProfileState.supportChat()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SupportChatStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return supportChat();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return supportChat?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (supportChat != null) {
      return supportChat();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return supportChat(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return supportChat?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (supportChat != null) {
      return supportChat(this);
    }
    return orElse();
  }
}

abstract class _SupportChatState implements ProfileState {
  const factory _SupportChatState() = _$SupportChatStateImpl;
}

/// @nodoc
abstract class _$$SignOutStateImplCopyWith<$Res> {
  factory _$$SignOutStateImplCopyWith(
          _$SignOutStateImpl value, $Res Function(_$SignOutStateImpl) then) =
      __$$SignOutStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SignOutStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$SignOutStateImpl>
    implements _$$SignOutStateImplCopyWith<$Res> {
  __$$SignOutStateImplCopyWithImpl(
      _$SignOutStateImpl _value, $Res Function(_$SignOutStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SignOutStateImpl implements _SignOutState {
  const _$SignOutStateImpl();

  @override
  String toString() {
    return 'ProfileState.signOut()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SignOutStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(UserModel user) main,
    required TResult Function() loading,
    required TResult Function(MessageDialogModel messageDialogModel) showDialog,
    required TResult Function() profile,
    required TResult Function() notifications,
    required TResult Function() myPoints,
    required TResult Function() carGarage,
    required TResult Function() myRequests,
    required TResult Function() evaluateCarRepair,
    required TResult Function() supportChat,
    required TResult Function() signOut,
  }) {
    return signOut();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(UserModel user)? main,
    TResult? Function()? loading,
    TResult? Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult? Function()? profile,
    TResult? Function()? notifications,
    TResult? Function()? myPoints,
    TResult? Function()? carGarage,
    TResult? Function()? myRequests,
    TResult? Function()? evaluateCarRepair,
    TResult? Function()? supportChat,
    TResult? Function()? signOut,
  }) {
    return signOut?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(UserModel user)? main,
    TResult Function()? loading,
    TResult Function(MessageDialogModel messageDialogModel)? showDialog,
    TResult Function()? profile,
    TResult Function()? notifications,
    TResult Function()? myPoints,
    TResult Function()? carGarage,
    TResult Function()? myRequests,
    TResult Function()? evaluateCarRepair,
    TResult Function()? supportChat,
    TResult Function()? signOut,
    required TResult orElse(),
  }) {
    if (signOut != null) {
      return signOut();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_MainState value) main,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_ProfileState value) profile,
    required TResult Function(_NotificationsState value) notifications,
    required TResult Function(_MyPointsState value) myPoints,
    required TResult Function(_CarGarageState value) carGarage,
    required TResult Function(_MyRequestsState value) myRequests,
    required TResult Function(_EvaluateCarRepairState value) evaluateCarRepair,
    required TResult Function(_SupportChatState value) supportChat,
    required TResult Function(_SignOutState value) signOut,
  }) {
    return signOut(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_MainState value)? main,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_ProfileState value)? profile,
    TResult? Function(_NotificationsState value)? notifications,
    TResult? Function(_MyPointsState value)? myPoints,
    TResult? Function(_CarGarageState value)? carGarage,
    TResult? Function(_MyRequestsState value)? myRequests,
    TResult? Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult? Function(_SupportChatState value)? supportChat,
    TResult? Function(_SignOutState value)? signOut,
  }) {
    return signOut?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_MainState value)? main,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_ProfileState value)? profile,
    TResult Function(_NotificationsState value)? notifications,
    TResult Function(_MyPointsState value)? myPoints,
    TResult Function(_CarGarageState value)? carGarage,
    TResult Function(_MyRequestsState value)? myRequests,
    TResult Function(_EvaluateCarRepairState value)? evaluateCarRepair,
    TResult Function(_SupportChatState value)? supportChat,
    TResult Function(_SignOutState value)? signOut,
    required TResult orElse(),
  }) {
    if (signOut != null) {
      return signOut(this);
    }
    return orElse();
  }
}

abstract class _SignOutState implements ProfileState {
  const factory _SignOutState() = _$SignOutStateImpl;
}
