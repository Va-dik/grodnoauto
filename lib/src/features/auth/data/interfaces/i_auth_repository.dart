import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/core/data/models/sign_in_model/sign_in_model.dart';
import 'package:grodno_sto/src/core/data/models/sign_up_model/sign_up_model.dart';
import 'package:grodno_sto/src/core/data/models/user_model/user_model.dart';

abstract interface class IAuthRepository {
  Future<Result<UserModel>> signIn({required SignInModel signInModel});

  Future<Result<UserModel>> signUp({required SignUpModel signUpModel});

  Future<Result<String>> resetPassword({required String email});

  Future<Result<UserModel>> emailVerification({
    required String email,
    required String verificationCode,
  });

  Future<Result<String>> signOut();

  Future<Result<UserModel>> getUserDataByToken();

  Future<Result<String>> resendVerificationCode({required String email});
}
