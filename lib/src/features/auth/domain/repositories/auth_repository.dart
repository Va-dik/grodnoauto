import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/domain/entities/auth_session.dart';

abstract interface class AuthRepository {
  Future<Result<bool>> requestLoginCode(LoginRequestDto request);

  Future<Result<bool>> requestRegistrationCode(RegisterRequestDto request);

  Future<Result<AuthSession>> verifyLogin(VerifyCodeRequestDto request);

  Future<Result<AuthSession>> verifyRegistration(VerifyCodeRequestDto request);

  Future<Result<bool>> resendCode(ResendCodeRequestDto request);

  Future<Result<UserEntity>> getCurrentUser();

  Future<Result<bool>> logout();
}