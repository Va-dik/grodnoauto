// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$CheckAuthEventImplCopyWith<$Res> {
  factory _$$CheckAuthEventImplCopyWith(_$CheckAuthEventImpl value,
          $Res Function(_$CheckAuthEventImpl) then) =
      __$$CheckAuthEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CheckAuthEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$CheckAuthEventImpl>
    implements _$$CheckAuthEventImplCopyWith<$Res> {
  __$$CheckAuthEventImplCopyWithImpl(
      _$CheckAuthEventImpl _value, $Res Function(_$CheckAuthEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CheckAuthEventImpl
    with DiagnosticableTreeMixin
    implements _CheckAuthEvent {
  const _$CheckAuthEventImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.checkAuth()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'AuthEvent.checkAuth'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CheckAuthEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return checkAuth();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return checkAuth?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (checkAuth != null) {
      return checkAuth();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return checkAuth(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return checkAuth?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (checkAuth != null) {
      return checkAuth(this);
    }
    return orElse();
  }
}

abstract class _CheckAuthEvent implements AuthEvent {
  const factory _CheckAuthEvent() = _$CheckAuthEventImpl;
}

/// @nodoc
abstract class _$$SignInSubmitEventImplCopyWith<$Res> {
  factory _$$SignInSubmitEventImplCopyWith(_$SignInSubmitEventImpl value,
          $Res Function(_$SignInSubmitEventImpl) then) =
      __$$SignInSubmitEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({SignInModel signInModel});

  $SignInModelCopyWith<$Res> get signInModel;
}

/// @nodoc
class __$$SignInSubmitEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignInSubmitEventImpl>
    implements _$$SignInSubmitEventImplCopyWith<$Res> {
  __$$SignInSubmitEventImplCopyWithImpl(_$SignInSubmitEventImpl _value,
      $Res Function(_$SignInSubmitEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? signInModel = null,
  }) {
    return _then(_$SignInSubmitEventImpl(
      signInModel: null == signInModel
          ? _value.signInModel
          : signInModel // ignore: cast_nullable_to_non_nullable
              as SignInModel,
    ));
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SignInModelCopyWith<$Res> get signInModel {
    return $SignInModelCopyWith<$Res>(_value.signInModel, (value) {
      return _then(_value.copyWith(signInModel: value));
    });
  }
}

/// @nodoc

class _$SignInSubmitEventImpl
    with DiagnosticableTreeMixin
    implements _SignInSubmitEvent {
  const _$SignInSubmitEventImpl({required this.signInModel});

  @override
  final SignInModel signInModel;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.signInSubmit(signInModel: $signInModel)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.signInSubmit'))
      ..add(DiagnosticsProperty('signInModel', signInModel));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignInSubmitEventImpl &&
            (identical(other.signInModel, signInModel) ||
                other.signInModel == signInModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, signInModel);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignInSubmitEventImplCopyWith<_$SignInSubmitEventImpl> get copyWith =>
      __$$SignInSubmitEventImplCopyWithImpl<_$SignInSubmitEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return signInSubmit(signInModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return signInSubmit?.call(signInModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (signInSubmit != null) {
      return signInSubmit(signInModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return signInSubmit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return signInSubmit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (signInSubmit != null) {
      return signInSubmit(this);
    }
    return orElse();
  }
}

abstract class _SignInSubmitEvent implements AuthEvent {
  const factory _SignInSubmitEvent({required final SignInModel signInModel}) =
      _$SignInSubmitEventImpl;

  SignInModel get signInModel;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignInSubmitEventImplCopyWith<_$SignInSubmitEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SignUpSubmitEventImplCopyWith<$Res> {
  factory _$$SignUpSubmitEventImplCopyWith(_$SignUpSubmitEventImpl value,
          $Res Function(_$SignUpSubmitEventImpl) then) =
      __$$SignUpSubmitEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({SignUpModel signUpModel});

  $SignUpModelCopyWith<$Res> get signUpModel;
}

/// @nodoc
class __$$SignUpSubmitEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignUpSubmitEventImpl>
    implements _$$SignUpSubmitEventImplCopyWith<$Res> {
  __$$SignUpSubmitEventImplCopyWithImpl(_$SignUpSubmitEventImpl _value,
      $Res Function(_$SignUpSubmitEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? signUpModel = null,
  }) {
    return _then(_$SignUpSubmitEventImpl(
      signUpModel: null == signUpModel
          ? _value.signUpModel
          : signUpModel // ignore: cast_nullable_to_non_nullable
              as SignUpModel,
    ));
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SignUpModelCopyWith<$Res> get signUpModel {
    return $SignUpModelCopyWith<$Res>(_value.signUpModel, (value) {
      return _then(_value.copyWith(signUpModel: value));
    });
  }
}

/// @nodoc

class _$SignUpSubmitEventImpl
    with DiagnosticableTreeMixin
    implements _SignUpSubmitEvent {
  const _$SignUpSubmitEventImpl({required this.signUpModel});

  @override
  final SignUpModel signUpModel;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.signUpSubmit(signUpModel: $signUpModel)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.signUpSubmit'))
      ..add(DiagnosticsProperty('signUpModel', signUpModel));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpSubmitEventImpl &&
            (identical(other.signUpModel, signUpModel) ||
                other.signUpModel == signUpModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, signUpModel);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpSubmitEventImplCopyWith<_$SignUpSubmitEventImpl> get copyWith =>
      __$$SignUpSubmitEventImplCopyWithImpl<_$SignUpSubmitEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return signUpSubmit(signUpModel);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return signUpSubmit?.call(signUpModel);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (signUpSubmit != null) {
      return signUpSubmit(signUpModel);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return signUpSubmit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return signUpSubmit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (signUpSubmit != null) {
      return signUpSubmit(this);
    }
    return orElse();
  }
}

abstract class _SignUpSubmitEvent implements AuthEvent {
  const factory _SignUpSubmitEvent({required final SignUpModel signUpModel}) =
      _$SignUpSubmitEventImpl;

  SignUpModel get signUpModel;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpSubmitEventImplCopyWith<_$SignUpSubmitEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResetPasswordSubmitEventImplCopyWith<$Res> {
  factory _$$ResetPasswordSubmitEventImplCopyWith(
          _$ResetPasswordSubmitEventImpl value,
          $Res Function(_$ResetPasswordSubmitEventImpl) then) =
      __$$ResetPasswordSubmitEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email});
}

/// @nodoc
class __$$ResetPasswordSubmitEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$ResetPasswordSubmitEventImpl>
    implements _$$ResetPasswordSubmitEventImplCopyWith<$Res> {
  __$$ResetPasswordSubmitEventImplCopyWithImpl(
      _$ResetPasswordSubmitEventImpl _value,
      $Res Function(_$ResetPasswordSubmitEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
  }) {
    return _then(_$ResetPasswordSubmitEventImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ResetPasswordSubmitEventImpl
    with DiagnosticableTreeMixin
    implements _ResetPasswordSubmitEvent {
  const _$ResetPasswordSubmitEventImpl({required this.email});

  @override
  final String email;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.resetPasswordSubmit(email: $email)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.resetPasswordSubmit'))
      ..add(DiagnosticsProperty('email', email));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResetPasswordSubmitEventImpl &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResetPasswordSubmitEventImplCopyWith<_$ResetPasswordSubmitEventImpl>
      get copyWith => __$$ResetPasswordSubmitEventImplCopyWithImpl<
          _$ResetPasswordSubmitEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return resetPasswordSubmit(email);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return resetPasswordSubmit?.call(email);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (resetPasswordSubmit != null) {
      return resetPasswordSubmit(email);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return resetPasswordSubmit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return resetPasswordSubmit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (resetPasswordSubmit != null) {
      return resetPasswordSubmit(this);
    }
    return orElse();
  }
}

abstract class _ResetPasswordSubmitEvent implements AuthEvent {
  const factory _ResetPasswordSubmitEvent({required final String email}) =
      _$ResetPasswordSubmitEventImpl;

  String get email;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResetPasswordSubmitEventImplCopyWith<_$ResetPasswordSubmitEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyEmailSubmitEventImplCopyWith<$Res> {
  factory _$$VerifyEmailSubmitEventImplCopyWith(
          _$VerifyEmailSubmitEventImpl value,
          $Res Function(_$VerifyEmailSubmitEventImpl) then) =
      __$$VerifyEmailSubmitEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String code});
}

/// @nodoc
class __$$VerifyEmailSubmitEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$VerifyEmailSubmitEventImpl>
    implements _$$VerifyEmailSubmitEventImplCopyWith<$Res> {
  __$$VerifyEmailSubmitEventImplCopyWithImpl(
      _$VerifyEmailSubmitEventImpl _value,
      $Res Function(_$VerifyEmailSubmitEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
  }) {
    return _then(_$VerifyEmailSubmitEventImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$VerifyEmailSubmitEventImpl
    with DiagnosticableTreeMixin
    implements _VerifyEmailSubmitEvent {
  const _$VerifyEmailSubmitEventImpl({required this.code});

  @override
  final String code;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.verifyEmailSubmit(code: $code)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.verifyEmailSubmit'))
      ..add(DiagnosticsProperty('code', code));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyEmailSubmitEventImpl &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyEmailSubmitEventImplCopyWith<_$VerifyEmailSubmitEventImpl>
      get copyWith => __$$VerifyEmailSubmitEventImplCopyWithImpl<
          _$VerifyEmailSubmitEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return verifyEmailSubmit(code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return verifyEmailSubmit?.call(code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (verifyEmailSubmit != null) {
      return verifyEmailSubmit(code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return verifyEmailSubmit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return verifyEmailSubmit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (verifyEmailSubmit != null) {
      return verifyEmailSubmit(this);
    }
    return orElse();
  }
}

abstract class _VerifyEmailSubmitEvent implements AuthEvent {
  const factory _VerifyEmailSubmitEvent({required final String code}) =
      _$VerifyEmailSubmitEventImpl;

  String get code;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyEmailSubmitEventImplCopyWith<_$VerifyEmailSubmitEventImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StateSwitcherEventImplCopyWith<$Res> {
  factory _$$StateSwitcherEventImplCopyWith(_$StateSwitcherEventImpl value,
          $Res Function(_$StateSwitcherEventImpl) then) =
      __$$StateSwitcherEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({AuthState pageState});

  $AuthStateCopyWith<$Res> get pageState;
}

/// @nodoc
class __$$StateSwitcherEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$StateSwitcherEventImpl>
    implements _$$StateSwitcherEventImplCopyWith<$Res> {
  __$$StateSwitcherEventImplCopyWithImpl(_$StateSwitcherEventImpl _value,
      $Res Function(_$StateSwitcherEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageState = null,
  }) {
    return _then(_$StateSwitcherEventImpl(
      pageState: null == pageState
          ? _value.pageState
          : pageState // ignore: cast_nullable_to_non_nullable
              as AuthState,
    ));
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthStateCopyWith<$Res> get pageState {
    return $AuthStateCopyWith<$Res>(_value.pageState, (value) {
      return _then(_value.copyWith(pageState: value));
    });
  }
}

/// @nodoc

class _$StateSwitcherEventImpl
    with DiagnosticableTreeMixin
    implements _StateSwitcherEvent {
  const _$StateSwitcherEventImpl({required this.pageState});

  @override
  final AuthState pageState;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.stateSwitcher(pageState: $pageState)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.stateSwitcher'))
      ..add(DiagnosticsProperty('pageState', pageState));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StateSwitcherEventImpl &&
            (identical(other.pageState, pageState) ||
                other.pageState == pageState));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pageState);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StateSwitcherEventImplCopyWith<_$StateSwitcherEventImpl> get copyWith =>
      __$$StateSwitcherEventImplCopyWithImpl<_$StateSwitcherEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return stateSwitcher(pageState);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return stateSwitcher?.call(pageState);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (stateSwitcher != null) {
      return stateSwitcher(pageState);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return stateSwitcher(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return stateSwitcher?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (stateSwitcher != null) {
      return stateSwitcher(this);
    }
    return orElse();
  }
}

abstract class _StateSwitcherEvent implements AuthEvent {
  const factory _StateSwitcherEvent({required final AuthState pageState}) =
      _$StateSwitcherEventImpl;

  AuthState get pageState;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StateSwitcherEventImplCopyWith<_$StateSwitcherEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ShowDialogEventImplCopyWith<$Res> {
  factory _$$ShowDialogEventImplCopyWith(_$ShowDialogEventImpl value,
          $Res Function(_$ShowDialogEventImpl) then) =
      __$$ShowDialogEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MessageDialogModel messageDialog});

  $MessageDialogModelCopyWith<$Res> get messageDialog;
}

/// @nodoc
class __$$ShowDialogEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$ShowDialogEventImpl>
    implements _$$ShowDialogEventImplCopyWith<$Res> {
  __$$ShowDialogEventImplCopyWithImpl(
      _$ShowDialogEventImpl _value, $Res Function(_$ShowDialogEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messageDialog = null,
  }) {
    return _then(_$ShowDialogEventImpl(
      messageDialog: null == messageDialog
          ? _value.messageDialog
          : messageDialog // ignore: cast_nullable_to_non_nullable
              as MessageDialogModel,
    ));
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageDialogModelCopyWith<$Res> get messageDialog {
    return $MessageDialogModelCopyWith<$Res>(_value.messageDialog, (value) {
      return _then(_value.copyWith(messageDialog: value));
    });
  }
}

/// @nodoc

class _$ShowDialogEventImpl
    with DiagnosticableTreeMixin
    implements _ShowDialogEvent {
  const _$ShowDialogEventImpl({required this.messageDialog});

  @override
  final MessageDialogModel messageDialog;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.showDialog(messageDialog: $messageDialog)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.showDialog'))
      ..add(DiagnosticsProperty('messageDialog', messageDialog));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShowDialogEventImpl &&
            (identical(other.messageDialog, messageDialog) ||
                other.messageDialog == messageDialog));
  }

  @override
  int get hashCode => Object.hash(runtimeType, messageDialog);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShowDialogEventImplCopyWith<_$ShowDialogEventImpl> get copyWith =>
      __$$ShowDialogEventImplCopyWithImpl<_$ShowDialogEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return showDialog(messageDialog);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return showDialog?.call(messageDialog);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (showDialog != null) {
      return showDialog(messageDialog);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return showDialog(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return showDialog?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (showDialog != null) {
      return showDialog(this);
    }
    return orElse();
  }
}

abstract class _ShowDialogEvent implements AuthEvent {
  const factory _ShowDialogEvent(
          {required final MessageDialogModel messageDialog}) =
      _$ShowDialogEventImpl;

  MessageDialogModel get messageDialog;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShowDialogEventImplCopyWith<_$ShowDialogEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SignOutEventImplCopyWith<$Res> {
  factory _$$SignOutEventImplCopyWith(
          _$SignOutEventImpl value, $Res Function(_$SignOutEventImpl) then) =
      __$$SignOutEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SignOutEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignOutEventImpl>
    implements _$$SignOutEventImplCopyWith<$Res> {
  __$$SignOutEventImplCopyWithImpl(
      _$SignOutEventImpl _value, $Res Function(_$SignOutEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SignOutEventImpl with DiagnosticableTreeMixin implements _SignOutEvent {
  const _$SignOutEventImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.signOut()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'AuthEvent.signOut'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SignOutEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return signOut();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return signOut?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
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
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return signOut(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return signOut?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (signOut != null) {
      return signOut(this);
    }
    return orElse();
  }
}

abstract class _SignOutEvent implements AuthEvent {
  const factory _SignOutEvent() = _$SignOutEventImpl;
}

/// @nodoc
abstract class _$$ResendVerificationCodeEventImplCopyWith<$Res> {
  factory _$$ResendVerificationCodeEventImplCopyWith(
          _$ResendVerificationCodeEventImpl value,
          $Res Function(_$ResendVerificationCodeEventImpl) then) =
      __$$ResendVerificationCodeEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResendVerificationCodeEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$ResendVerificationCodeEventImpl>
    implements _$$ResendVerificationCodeEventImplCopyWith<$Res> {
  __$$ResendVerificationCodeEventImplCopyWithImpl(
      _$ResendVerificationCodeEventImpl _value,
      $Res Function(_$ResendVerificationCodeEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResendVerificationCodeEventImpl
    with DiagnosticableTreeMixin
    implements _ResendVerificationCodeEvent {
  const _$ResendVerificationCodeEventImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthEvent.resendVerificationCode()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthEvent.resendVerificationCode'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResendVerificationCodeEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() checkAuth,
    required TResult Function(SignInModel signInModel) signInSubmit,
    required TResult Function(SignUpModel signUpModel) signUpSubmit,
    required TResult Function(String email) resetPasswordSubmit,
    required TResult Function(String code) verifyEmailSubmit,
    required TResult Function(AuthState pageState) stateSwitcher,
    required TResult Function(MessageDialogModel messageDialog) showDialog,
    required TResult Function() signOut,
    required TResult Function() resendVerificationCode,
  }) {
    return resendVerificationCode();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? checkAuth,
    TResult? Function(SignInModel signInModel)? signInSubmit,
    TResult? Function(SignUpModel signUpModel)? signUpSubmit,
    TResult? Function(String email)? resetPasswordSubmit,
    TResult? Function(String code)? verifyEmailSubmit,
    TResult? Function(AuthState pageState)? stateSwitcher,
    TResult? Function(MessageDialogModel messageDialog)? showDialog,
    TResult? Function()? signOut,
    TResult? Function()? resendVerificationCode,
  }) {
    return resendVerificationCode?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? checkAuth,
    TResult Function(SignInModel signInModel)? signInSubmit,
    TResult Function(SignUpModel signUpModel)? signUpSubmit,
    TResult Function(String email)? resetPasswordSubmit,
    TResult Function(String code)? verifyEmailSubmit,
    TResult Function(AuthState pageState)? stateSwitcher,
    TResult Function(MessageDialogModel messageDialog)? showDialog,
    TResult Function()? signOut,
    TResult Function()? resendVerificationCode,
    required TResult orElse(),
  }) {
    if (resendVerificationCode != null) {
      return resendVerificationCode();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_CheckAuthEvent value) checkAuth,
    required TResult Function(_SignInSubmitEvent value) signInSubmit,
    required TResult Function(_SignUpSubmitEvent value) signUpSubmit,
    required TResult Function(_ResetPasswordSubmitEvent value)
        resetPasswordSubmit,
    required TResult Function(_VerifyEmailSubmitEvent value) verifyEmailSubmit,
    required TResult Function(_StateSwitcherEvent value) stateSwitcher,
    required TResult Function(_ShowDialogEvent value) showDialog,
    required TResult Function(_SignOutEvent value) signOut,
    required TResult Function(_ResendVerificationCodeEvent value)
        resendVerificationCode,
  }) {
    return resendVerificationCode(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_CheckAuthEvent value)? checkAuth,
    TResult? Function(_SignInSubmitEvent value)? signInSubmit,
    TResult? Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult? Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult? Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult? Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult? Function(_ShowDialogEvent value)? showDialog,
    TResult? Function(_SignOutEvent value)? signOut,
    TResult? Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
  }) {
    return resendVerificationCode?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_CheckAuthEvent value)? checkAuth,
    TResult Function(_SignInSubmitEvent value)? signInSubmit,
    TResult Function(_SignUpSubmitEvent value)? signUpSubmit,
    TResult Function(_ResetPasswordSubmitEvent value)? resetPasswordSubmit,
    TResult Function(_VerifyEmailSubmitEvent value)? verifyEmailSubmit,
    TResult Function(_StateSwitcherEvent value)? stateSwitcher,
    TResult Function(_ShowDialogEvent value)? showDialog,
    TResult Function(_SignOutEvent value)? signOut,
    TResult Function(_ResendVerificationCodeEvent value)?
        resendVerificationCode,
    required TResult orElse(),
  }) {
    if (resendVerificationCode != null) {
      return resendVerificationCode(this);
    }
    return orElse();
  }
}

abstract class _ResendVerificationCodeEvent implements AuthEvent {
  const factory _ResendVerificationCodeEvent() =
      _$ResendVerificationCodeEventImpl;
}

/// @nodoc
mixin _$AuthState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SignInStateImplCopyWith<$Res> {
  factory _$$SignInStateImplCopyWith(
          _$SignInStateImpl value, $Res Function(_$SignInStateImpl) then) =
      __$$SignInStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SignInStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$SignInStateImpl>
    implements _$$SignInStateImplCopyWith<$Res> {
  __$$SignInStateImplCopyWithImpl(
      _$SignInStateImpl _value, $Res Function(_$SignInStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SignInStateImpl with DiagnosticableTreeMixin implements _SignInState {
  const _$SignInStateImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.signIn()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'AuthState.signIn'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SignInStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) {
    return signIn();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) {
    return signIn?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) {
    return signIn(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) {
    return signIn?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(this);
    }
    return orElse();
  }
}

abstract class _SignInState implements AuthState {
  const factory _SignInState() = _$SignInStateImpl;
}

/// @nodoc
abstract class _$$SignUpStateImplCopyWith<$Res> {
  factory _$$SignUpStateImplCopyWith(
          _$SignUpStateImpl value, $Res Function(_$SignUpStateImpl) then) =
      __$$SignUpStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SignUpStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$SignUpStateImpl>
    implements _$$SignUpStateImplCopyWith<$Res> {
  __$$SignUpStateImplCopyWithImpl(
      _$SignUpStateImpl _value, $Res Function(_$SignUpStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SignUpStateImpl with DiagnosticableTreeMixin implements _SignUpState {
  const _$SignUpStateImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.signUp()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'AuthState.signUp'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SignUpStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) {
    return signUp();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) {
    return signUp?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
    required TResult orElse(),
  }) {
    if (signUp != null) {
      return signUp();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) {
    return signUp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) {
    return signUp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) {
    if (signUp != null) {
      return signUp(this);
    }
    return orElse();
  }
}

abstract class _SignUpState implements AuthState {
  const factory _SignUpState() = _$SignUpStateImpl;
}

/// @nodoc
abstract class _$$ResetPasswordStateImplCopyWith<$Res> {
  factory _$$ResetPasswordStateImplCopyWith(_$ResetPasswordStateImpl value,
          $Res Function(_$ResetPasswordStateImpl) then) =
      __$$ResetPasswordStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetPasswordStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$ResetPasswordStateImpl>
    implements _$$ResetPasswordStateImplCopyWith<$Res> {
  __$$ResetPasswordStateImplCopyWithImpl(_$ResetPasswordStateImpl _value,
      $Res Function(_$ResetPasswordStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetPasswordStateImpl
    with DiagnosticableTreeMixin
    implements _ResetPasswordState {
  const _$ResetPasswordStateImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.resetPassword()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'AuthState.resetPassword'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetPasswordStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) {
    return resetPassword();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) {
    return resetPassword?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
    required TResult orElse(),
  }) {
    if (resetPassword != null) {
      return resetPassword();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) {
    return resetPassword(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) {
    return resetPassword?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) {
    if (resetPassword != null) {
      return resetPassword(this);
    }
    return orElse();
  }
}

abstract class _ResetPasswordState implements AuthState {
  const factory _ResetPasswordState() = _$ResetPasswordStateImpl;
}

/// @nodoc
abstract class _$$EmailVerificationStateImplCopyWith<$Res> {
  factory _$$EmailVerificationStateImplCopyWith(
          _$EmailVerificationStateImpl value,
          $Res Function(_$EmailVerificationStateImpl) then) =
      __$$EmailVerificationStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email});
}

/// @nodoc
class __$$EmailVerificationStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$EmailVerificationStateImpl>
    implements _$$EmailVerificationStateImplCopyWith<$Res> {
  __$$EmailVerificationStateImplCopyWithImpl(
      _$EmailVerificationStateImpl _value,
      $Res Function(_$EmailVerificationStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
  }) {
    return _then(_$EmailVerificationStateImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$EmailVerificationStateImpl
    with DiagnosticableTreeMixin
    implements _EmailVerificationState {
  const _$EmailVerificationStateImpl({required this.email});

  @override
  final String email;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.emailVerification(email: $email)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthState.emailVerification'))
      ..add(DiagnosticsProperty('email', email));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmailVerificationStateImpl &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmailVerificationStateImplCopyWith<_$EmailVerificationStateImpl>
      get copyWith => __$$EmailVerificationStateImplCopyWithImpl<
          _$EmailVerificationStateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) {
    return emailVerification(email);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) {
    return emailVerification?.call(email);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
    required TResult orElse(),
  }) {
    if (emailVerification != null) {
      return emailVerification(email);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) {
    return emailVerification(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) {
    return emailVerification?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) {
    if (emailVerification != null) {
      return emailVerification(this);
    }
    return orElse();
  }
}

abstract class _EmailVerificationState implements AuthState {
  const factory _EmailVerificationState({required final String email}) =
      _$EmailVerificationStateImpl;

  String get email;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmailVerificationStateImplCopyWith<_$EmailVerificationStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadingStateImplCopyWith<$Res> {
  factory _$$LoadingStateImplCopyWith(
          _$LoadingStateImpl value, $Res Function(_$LoadingStateImpl) then) =
      __$$LoadingStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$LoadingStateImpl>
    implements _$$LoadingStateImplCopyWith<$Res> {
  __$$LoadingStateImplCopyWithImpl(
      _$LoadingStateImpl _value, $Res Function(_$LoadingStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingStateImpl with DiagnosticableTreeMixin implements _LoadingState {
  const _$LoadingStateImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.loading()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'AuthState.loading'));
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
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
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
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _LoadingState implements AuthState {
  const factory _LoadingState() = _$LoadingStateImpl;
}

/// @nodoc
abstract class _$$ShowDialogStateImplCopyWith<$Res> {
  factory _$$ShowDialogStateImplCopyWith(_$ShowDialogStateImpl value,
          $Res Function(_$ShowDialogStateImpl) then) =
      __$$ShowDialogStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MessageDialogModel messageDialog, AuthState? previousState});

  $MessageDialogModelCopyWith<$Res> get messageDialog;
  $AuthStateCopyWith<$Res>? get previousState;
}

/// @nodoc
class __$$ShowDialogStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$ShowDialogStateImpl>
    implements _$$ShowDialogStateImplCopyWith<$Res> {
  __$$ShowDialogStateImplCopyWithImpl(
      _$ShowDialogStateImpl _value, $Res Function(_$ShowDialogStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messageDialog = null,
    Object? previousState = freezed,
  }) {
    return _then(_$ShowDialogStateImpl(
      messageDialog: null == messageDialog
          ? _value.messageDialog
          : messageDialog // ignore: cast_nullable_to_non_nullable
              as MessageDialogModel,
      previousState: freezed == previousState
          ? _value.previousState
          : previousState // ignore: cast_nullable_to_non_nullable
              as AuthState?,
    ));
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageDialogModelCopyWith<$Res> get messageDialog {
    return $MessageDialogModelCopyWith<$Res>(_value.messageDialog, (value) {
      return _then(_value.copyWith(messageDialog: value));
    });
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthStateCopyWith<$Res>? get previousState {
    if (_value.previousState == null) {
      return null;
    }

    return $AuthStateCopyWith<$Res>(_value.previousState!, (value) {
      return _then(_value.copyWith(previousState: value));
    });
  }
}

/// @nodoc

class _$ShowDialogStateImpl
    with DiagnosticableTreeMixin
    implements _ShowDialogState {
  const _$ShowDialogStateImpl(
      {required this.messageDialog, this.previousState});

  @override
  final MessageDialogModel messageDialog;
  @override
  final AuthState? previousState;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.showDialog(messageDialog: $messageDialog, previousState: $previousState)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthState.showDialog'))
      ..add(DiagnosticsProperty('messageDialog', messageDialog))
      ..add(DiagnosticsProperty('previousState', previousState));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShowDialogStateImpl &&
            (identical(other.messageDialog, messageDialog) ||
                other.messageDialog == messageDialog) &&
            (identical(other.previousState, previousState) ||
                other.previousState == previousState));
  }

  @override
  int get hashCode => Object.hash(runtimeType, messageDialog, previousState);

  /// Create a copy of AuthState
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
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) {
    return showDialog(messageDialog, previousState);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) {
    return showDialog?.call(messageDialog, previousState);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
    required TResult orElse(),
  }) {
    if (showDialog != null) {
      return showDialog(messageDialog, previousState);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) {
    return showDialog(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) {
    return showDialog?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) {
    if (showDialog != null) {
      return showDialog(this);
    }
    return orElse();
  }
}

abstract class _ShowDialogState implements AuthState {
  const factory _ShowDialogState(
      {required final MessageDialogModel messageDialog,
      final AuthState? previousState}) = _$ShowDialogStateImpl;

  MessageDialogModel get messageDialog;
  AuthState? get previousState;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShowDialogStateImplCopyWith<_$ShowDialogStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthorizedStateImplCopyWith<$Res> {
  factory _$$AuthorizedStateImplCopyWith(_$AuthorizedStateImpl value,
          $Res Function(_$AuthorizedStateImpl) then) =
      __$$AuthorizedStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UserModel user});

  $UserModelCopyWith<$Res> get user;
}

/// @nodoc
class __$$AuthorizedStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthorizedStateImpl>
    implements _$$AuthorizedStateImplCopyWith<$Res> {
  __$$AuthorizedStateImplCopyWithImpl(
      _$AuthorizedStateImpl _value, $Res Function(_$AuthorizedStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_$AuthorizedStateImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
    ));
  }

  /// Create a copy of AuthState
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

class _$AuthorizedStateImpl
    with DiagnosticableTreeMixin
    implements _AuthorizedState {
  const _$AuthorizedStateImpl({required this.user});

  @override
  final UserModel user;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AuthState.authorized(user: $user)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AuthState.authorized'))
      ..add(DiagnosticsProperty('user', user));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthorizedStateImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthorizedStateImplCopyWith<_$AuthorizedStateImpl> get copyWith =>
      __$$AuthorizedStateImplCopyWithImpl<_$AuthorizedStateImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signIn,
    required TResult Function() signUp,
    required TResult Function() resetPassword,
    required TResult Function(String email) emailVerification,
    required TResult Function() loading,
    required TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)
        showDialog,
    required TResult Function(UserModel user) authorized,
  }) {
    return authorized(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signIn,
    TResult? Function()? signUp,
    TResult? Function()? resetPassword,
    TResult? Function(String email)? emailVerification,
    TResult? Function()? loading,
    TResult? Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult? Function(UserModel user)? authorized,
  }) {
    return authorized?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signIn,
    TResult Function()? signUp,
    TResult Function()? resetPassword,
    TResult Function(String email)? emailVerification,
    TResult Function()? loading,
    TResult Function(
            MessageDialogModel messageDialog, AuthState? previousState)?
        showDialog,
    TResult Function(UserModel user)? authorized,
    required TResult orElse(),
  }) {
    if (authorized != null) {
      return authorized(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInState value) signIn,
    required TResult Function(_SignUpState value) signUp,
    required TResult Function(_ResetPasswordState value) resetPassword,
    required TResult Function(_EmailVerificationState value) emailVerification,
    required TResult Function(_LoadingState value) loading,
    required TResult Function(_ShowDialogState value) showDialog,
    required TResult Function(_AuthorizedState value) authorized,
  }) {
    return authorized(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInState value)? signIn,
    TResult? Function(_SignUpState value)? signUp,
    TResult? Function(_ResetPasswordState value)? resetPassword,
    TResult? Function(_EmailVerificationState value)? emailVerification,
    TResult? Function(_LoadingState value)? loading,
    TResult? Function(_ShowDialogState value)? showDialog,
    TResult? Function(_AuthorizedState value)? authorized,
  }) {
    return authorized?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInState value)? signIn,
    TResult Function(_SignUpState value)? signUp,
    TResult Function(_ResetPasswordState value)? resetPassword,
    TResult Function(_EmailVerificationState value)? emailVerification,
    TResult Function(_LoadingState value)? loading,
    TResult Function(_ShowDialogState value)? showDialog,
    TResult Function(_AuthorizedState value)? authorized,
    required TResult orElse(),
  }) {
    if (authorized != null) {
      return authorized(this);
    }
    return orElse();
  }
}

abstract class _AuthorizedState implements AuthState {
  const factory _AuthorizedState({required final UserModel user}) =
      _$AuthorizedStateImpl;

  UserModel get user;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthorizedStateImplCopyWith<_$AuthorizedStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
