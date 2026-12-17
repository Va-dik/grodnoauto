import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/domain/entities/auth_session.dart';
import 'package:grodno_sto/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';

void main() {
  test(
    'starts in loading state and enters guest mode when no session exists',
    () async {
      final bloc = SmsAuthBloc(authRepository: _FakeAuthRepository());
      expect(
        bloc.state.maybeWhen(loading: () => true, orElse: () => false),
        isTrue,
      );

      final guestState = bloc.stream.firstWhere(
        (state) => state.maybeWhen(guest: () => true, orElse: () => false),
      );
      bloc.add(const SmsAuthEvent.checkAuth());

      await guestState;
      expect(
        bloc.state.maybeWhen(guest: () => true, orElse: () => false),
        isTrue,
      );
      await bloc.close();
    },
  );

  test('restores an authenticated session when a saved user exists', () async {
    final user = UserEntity(
      id: 1,
      lastName: 'Иванов',
      firstName: 'Иван',
      phone: '+375291234567',
      consent1: true,
      consent2: true,
      consent3: true,
    );
    final bloc = SmsAuthBloc(authRepository: _FakeAuthRepository(user: user));
    final authenticatedState = bloc.stream.firstWhere(
      (state) =>
          state.maybeWhen(authenticated: (_) => true, orElse: () => false),
    );
    bloc.add(const SmsAuthEvent.checkAuth());

    await authenticatedState;
    expect(
      bloc.state.maybeWhen(
        authenticated: (restoredUser) => restoredUser == user,
        orElse: () => false,
      ),
      isTrue,
    );
    await bloc.close();
  });

  test('authorization action opens login state', () async {
    final bloc = SmsAuthBloc(authRepository: _FakeAuthRepository());
    final loginState = bloc.stream.firstWhere(
      (state) =>
          state.maybeWhen(unauthenticated: () => true, orElse: () => false),
    );
    bloc.add(const SmsAuthEvent.showLogin());

    await loginState;
    expect(
      bloc.state.maybeWhen(unauthenticated: () => true, orElse: () => false),
      isTrue,
    );
    await bloc.close();
  });

  test(
    'authorization can be opened again after returning to guest mode',
    () async {
      final bloc = SmsAuthBloc(authRepository: _FakeAuthRepository());

      Future<void> addAndWait(
        SmsAuthEvent event,
        bool Function(SmsAuthState) matches,
      ) async {
        final nextState = bloc.stream.firstWhere(matches);
        bloc.add(event);
        await nextState;
      }

      await addAndWait(
        const SmsAuthEvent.checkAuth(),
        (state) => state.maybeWhen(guest: () => true, orElse: () => false),
      );
      await addAndWait(
        const SmsAuthEvent.showLogin(),
        (state) =>
            state.maybeWhen(unauthenticated: () => true, orElse: () => false),
      );
      await addAndWait(
        const SmsAuthEvent.checkAuth(),
        (state) => state.maybeWhen(guest: () => true, orElse: () => false),
      );
      await addAndWait(
        const SmsAuthEvent.showLogin(),
        (state) =>
            state.maybeWhen(unauthenticated: () => true, orElse: () => false),
      );

      expect(
        bloc.state.maybeWhen(unauthenticated: () => true, orElse: () => false),
        isTrue,
      );
      await bloc.close();
    },
  );

  test('logout ends on the login screen state', () async {
    final bloc = SmsAuthBloc(authRepository: _FakeAuthRepository());
    final loggedOutState = bloc.stream.firstWhere(
      (state) =>
          state.maybeWhen(unauthenticated: () => true, orElse: () => false),
    );
    bloc.add(const SmsAuthEvent.logout());

    await loggedOutState;
    expect(
      bloc.state.maybeWhen(unauthenticated: () => true, orElse: () => false),
      isTrue,
    );
    await bloc.close();
  });
}

class _FakeAuthRepository implements AuthRepository {
  const _FakeAuthRepository({this.user});

  final UserEntity? user;

  @override
  Future<Result<UserEntity>> getCurrentUser() async {
    final currentUser = user;
    if (currentUser == null) {
      return const Result.failure(message: 'No saved session');
    }
    return Result.success(data: currentUser);
  }

  @override
  Future<Result<bool>> logout() async => const Result.success(data: true);

  @override
  Future<Result<bool>> requestLoginCode(LoginRequestDto request) async =>
      const Result.success(data: true);

  @override
  Future<Result<bool>> requestRegistrationCode(
    RegisterRequestDto request,
  ) async => const Result.success(data: true);

  @override
  Future<Result<bool>> resendCode(ResendCodeRequestDto request) async =>
      const Result.success(data: true);

  @override
  Future<Result<AuthSession>> verifyLogin(VerifyCodeRequestDto request) async =>
      const Result.failure(message: 'Not implemented');

  @override
  Future<Result<AuthSession>> verifyRegistration(
    VerifyCodeRequestDto request,
  ) async => const Result.failure(message: 'Not implemented');
}
