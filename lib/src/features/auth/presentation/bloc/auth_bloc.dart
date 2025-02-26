import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/message_dialog_model/message_dialog_model.dart';
import 'package:grodno_sto/src/core/data/models/sign_in_model/sign_in_model.dart';
import 'package:grodno_sto/src/core/data/models/sign_up_model/sign_up_model.dart';
import 'package:grodno_sto/src/core/data/models/user_model/user_model.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/interfaces/i_auth_repository.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final IAuthRepository _authRepository;

  AuthBloc({required IAuthRepository authRepository})
      : _authRepository = authRepository,
        // Вызывается при инициализации блока.
        // В super передается начальное состояние блока.
        super(const AuthState.signIn()) {
    on<AuthEvent>(
      // Так же, конструкция event.when() сгенерирована Freezed.
      // В зависимости от типа события вызывается соответствующий метод.
      (event, emit) async => event.when(
        checkAuth: () async => await _onCheckAuth(emit),
        stateSwitcher: (pageState) => _onStateSwitcher(pageState, emit),
        signInSubmit: (signInModel) async =>
            await _onSignInSubmit(signInModel, emit),
        signUpSubmit: (signUpModel) async =>
            await _onSignUpSubmit(signUpModel, emit),
        resetPasswordSubmit: (email) async =>
            await _onResetPasswordSubmit(email, emit),
        verifyEmailSubmit: (code) async =>
            await _onVerifyEmailSubmit(code, emit),
        signOut: () async => await _onSignOutSubmit(emit),
        resendVerificationCode: () async =>
            await _onResendVerificationCode(emit),
        showDialog: (messageDialog) async =>
            emit(AuthState.showDialog(messageDialog: messageDialog)),
      ),
    );
  }

  Future<void> _onResendVerificationCode(Emitter<AuthState> emit) async {
    await state.whenOrNull(emailVerification: (email) async {
      // Я придумал легкий вариант обработки статусов ответов от сервера с помощью класса Result.
      // Который позволяет удобно, в зависимости от ситуации возвращаться состояния и сообщения об операциях.
      // Этот принцип используется во всех методах ниже.
      // В принципе потом можно порефачить и сделать универсальный метод. Но это позже.
      final result = await _authRepository.resendVerificationCode(email: email);

      result.when(
        success: (message) {
          emit(AuthState.showDialog(
            previousState: state,
            messageDialog: MessageDialogModel.success(
              description: message,
            ),
          ));
        },
        failure: (message) {
          emit(AuthState.showDialog(
            previousState: state,
            messageDialog: MessageDialogModel.error(description: message),
          ));
        },
      );
    });
  }

  Future<void> _onSignOutSubmit(Emitter<AuthState> emit) async {
    await state.whenOrNull(emailVerification: (email) async {
      final result = await _authRepository.signOut();

      result.when(
        success: (message) {
          emit(AuthState.showDialog(
            previousState: const AuthState.signIn(),
            messageDialog: MessageDialogModel.success(
              description: message,
            ),
          ));
        },
        failure: (message) {
          emit(AuthState.showDialog(
            previousState: state,
            messageDialog: MessageDialogModel.error(description: message),
          ));
        },
      );
    });
  }

  Future<void> _onCheckAuth(Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    if (await UserJwtTokenStorageImpl().getJwtToken() == null) {
      return emit(const AuthState.signIn());
    }

    final result = await _authRepository.getUserDataByToken();

    result.when(
      success: (user) {
        if (user.emailVerifiedAt != null) {
          emit(AuthState.authorized(user: user));
        } else {
          emit(AuthState.emailVerification(email: user.email));
        }
      },
      failure: (message) {
        emit(const AuthState.signIn());
      },
    );
  }

  void _onStateSwitcher(AuthState pageState, Emitter<AuthState> emit) =>
      emit(pageState);

  Future<void> _onSignInSubmit(
      SignInModel signInModel, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    final result = await _authRepository.signIn(signInModel: signInModel);

    result.when(
      success: (user) {
        if (user.emailVerifiedAt != null) {
          emit(AuthState.authorized(user: user));
        } else {
          emit(AuthState.emailVerification(email: user.email));
        }
      },
      failure: (message) {
        emit(AuthState.showDialog(
          previousState: const AuthState.signIn(),
          messageDialog: MessageDialogModel.error(
            description: message,
          ),
        ));
      },
    );
  }

  Future<void> _onSignUpSubmit(
      SignUpModel signUpModel, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());

    final result = await _authRepository.signUp(signUpModel: signUpModel);

    result.when(
      success: (user) => emit(AuthState.emailVerification(email: user.email)),
      failure: (message) {
        emit(AuthState.showDialog(
          previousState: const AuthState.signUp(),
          messageDialog: MessageDialogModel.error(
            description: message,
          ),
        ));
      },
    );
  }

  Future<void> _onResetPasswordSubmit(
      String email, Emitter<AuthState> emit) async {
    print('start reset password');

    emit(const AuthState.loading());

    final result = await _authRepository.resetPassword(email: email);

    result.when(
      success: (_) => emit(
        const AuthState.showDialog(
          previousState: AuthState.signIn(),
          messageDialog: MessageDialogModel.success(
            description:
                'Безопасность вашего аккаунта - наш приоритет! Мы отправили новый паоль учётной записи на указанную почту.',
          ),
        ),
      ),
      failure: (message) {
        emit(AuthState.showDialog(
          previousState: const AuthState.resetPassword(),
          messageDialog: MessageDialogModel.error(description: message),
        ));
      },
    );
  }

  Future<void> _onVerifyEmailSubmit(
      String code, Emitter<AuthState> emit) async {
    await state.whenOrNull(emailVerification: (email) async {
      final result = await _authRepository.emailVerification(
        email: email,
        verificationCode: code,
      );

      result.when(
        success: (user) => emit(AuthState.authorized(user: user)),
        failure: (message) {
          emit(AuthState.showDialog(
            previousState: AuthState.emailVerification(email: email),
            messageDialog: MessageDialogModel.error(description: message),
          ));
        },
      );
    });
  }
}
