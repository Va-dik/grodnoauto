import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/domain/entities/auth_session.dart';
import 'package:grodno_sto/src/features/auth/domain/repositories/auth_repository.dart';

part 'sms_auth_bloc.freezed.dart';
part 'sms_auth_event.dart';
part 'sms_auth_state.dart';

class SmsAuthBloc extends Bloc<SmsAuthEvent, SmsAuthState> {
  final AuthRepository _authRepository;

  StreamSubscription<void>? _sessionExpiredSubscription;
  bool _handlingSessionExpiry = false;

  // События обрабатываются конкурентно: без этих флагов двойной тап
  // даёт два verify/logout/resend параллельно.
  bool _verifyInFlight = false;
  bool _logoutInFlight = false;
  bool _resendInFlight = false;
  // Двойной запрос кода = две SMS, вторая инвалидирует первую.
  bool _codeRequestInFlight = false;

  SmsAuthBloc({required this._authRepository})
    : super(const SmsAuthState.loading()) {
    // Интерцептор сообщил, что сессия мертва окончательно (401 и refresh
    // не помог, токен удалён): перепроверяемся и уходим в гостя, чтобы UI
    // не оставался «авторизованным» без токена.
    _sessionExpiredSubscription = UserJwtTokenStorageImpl().sessionExpired
        .listen((_) {
          if (_handlingSessionExpiry) return;
          final isAuthenticated = state.maybeWhen(
            authenticated: (_) => true,
            orElse: () => false,
          );
          if (!isAuthenticated) return;
          _handlingSessionExpiry = true;
          add(const SmsAuthEvent.checkAuth());
        });
    on<SmsAuthEvent>((event, emit) async {
      await event.when(
        checkAuth: () => _checkAuth(emit),
        showLogin: () async => emit(const SmsAuthState.unauthenticated()),
        showRegistration: () async => emit(const SmsAuthState.registration()),
        requestLoginCode: (phone) => _requestLoginCode(phone, emit),
        requestRegistrationCode: (request) =>
            _requestRegistrationCode(request, emit),
        verifyLogin: (request) => _verifyLogin(request, emit),
        verifyRegistration: (request) => _verifyRegistration(request, emit),
        resendCode: (request) => _resendCode(request, emit),
        logout: () => _logout(emit),
      );
    });
  }

  Future<void> _checkAuth(Emitter<SmsAuthState> emit) async {
    // При истечении сессии не мигаем loading поверх авторизованного UI:
    // сразу guest по failure (токена уже нет, запрос отклонится локально).
    final isAuthenticated = state.maybeWhen(
      authenticated: (_) => true,
      orElse: () => false,
    );
    if (!isAuthenticated) {
      emit(const SmsAuthState.loading());
    }
    try {
      final result = await _authRepository.getCurrentUser();
      result.when(
        success: (user) => emit(SmsAuthState.authenticated(user: user)),
        failure: (_) => emit(const SmsAuthState.guest()),
      );
    } finally {
      _handlingSessionExpiry = false;
    }
  }

  @override
  Future<void> close() async {
    await _sessionExpiredSubscription?.cancel();
    return super.close();
  }

  Future<void> _requestLoginCode(
    String phone,
    Emitter<SmsAuthState> emit,
  ) async {
    if (_codeRequestInFlight) return;
    _codeRequestInFlight = true;
    try {
      emit(const SmsAuthState.loading());
      final result = await _authRepository.requestLoginCode(
        LoginRequestDto(phone: phone),
      );
      result.when(
        success: (_) =>
            emit(SmsAuthState.codeSent(phone: phone, isRegistration: false)),
        failure: (message) => emit(
          SmsAuthState.failure(message: message, isRegistration: false),
        ),
      );
    } finally {
      _codeRequestInFlight = false;
    }
  }

  Future<void> _requestRegistrationCode(
    RegisterRequestDto request,
    Emitter<SmsAuthState> emit,
  ) async {
    if (_codeRequestInFlight) return;
    _codeRequestInFlight = true;
    try {
      emit(const SmsAuthState.loading());
      final result = await _authRepository.requestRegistrationCode(request);
      result.when(
        success: (_) => emit(
          SmsAuthState.codeSent(phone: request.phone, isRegistration: true),
        ),
        failure: (message) => emit(
          SmsAuthState.failure(message: message, isRegistration: true),
        ),
      );
    } finally {
      _codeRequestInFlight = false;
    }
  }

  Future<void> _verifyLogin(
    VerifyCodeRequestDto request,
    Emitter<SmsAuthState> emit,
  ) async {
    await _verify(
      verify: () => _authRepository.verifyLogin(request),
      phone: request.phone,
      isRegistration: false,
      emit: emit,
    );
  }

  Future<void> _verifyRegistration(
    VerifyCodeRequestDto request,
    Emitter<SmsAuthState> emit,
  ) async {
    await _verify(
      verify: () => _authRepository.verifyRegistration(request),
      phone: request.phone,
      isRegistration: true,
      emit: emit,
    );
  }

  Future<void> _verify({
    required Future<Result<AuthSession>> Function() verify,
    required String phone,
    required bool isRegistration,
    required Emitter<SmsAuthState> emit,
  }) async {
    if (_verifyInFlight) return;
    _verifyInFlight = true;
    try {
      emit(const SmsAuthState.loading());
      final result = await verify();
      result.when(
        success: (session) =>
            emit(SmsAuthState.authenticated(user: session.user)),
        // Неверный код — не повод выкидывать к вводу номера: failure с
        // телефоном оставляет пользователя на экране кода, можно ввести
        // ещё раз.
        failure: (message) => emit(
          SmsAuthState.failure(
            message: message,
            isRegistration: isRegistration,
            phone: phone,
          ),
        ),
      );
    } finally {
      _verifyInFlight = false;
    }
  }

  Future<void> _resendCode(
    ResendCodeRequestDto request,
    Emitter<SmsAuthState> emit,
  ) async {
    if (_resendInFlight) return;
    _resendInFlight = true;
    try {
      // Loading нужен и как индикатор запроса, и чтобы последующий
      // codeSent не совпал с текущим состоянием: равное состояние bloc
      // не эмитит, и страница не узнала бы об успешной повторной отправке.
      emit(const SmsAuthState.loading());
      final result = await _authRepository.resendCode(request);
      result.when(
        success: (_) => emit(
          SmsAuthState.codeSent(
            phone: request.phone,
            isRegistration: request.type == 'registration',
          ),
        ),
        failure: (message) => emit(
          SmsAuthState.failure(
            message: message,
            isRegistration: request.type == 'registration',
            phone: request.phone,
          ),
        ),
      );
    } finally {
      _resendInFlight = false;
    }
  }

  Future<void> _logout(Emitter<SmsAuthState> emit) async {
    if (_logoutInFlight) return;
    _logoutInFlight = true;
    try {
      emit(const SmsAuthState.loading());
      await _authRepository.logout();
      emit(const SmsAuthState.unauthenticated());
    } finally {
      _logoutInFlight = false;
    }
  }
}
