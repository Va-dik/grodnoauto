import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_change_input.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_consent.dart';

abstract interface class ProfileRepository {
  Future<Result<({Profile profile, ProfileCounts counts})>> getProfile();

  Future<Result<bool>> updateConsent({
    required ProfileConsent consent,
    required bool value,
  });

  Future<Result<String>> uploadAvatar({required String filePath});

  Future<Result<String>> changeProfile({required ProfileChangeInput input});

  Future<Result<String>> requestPhoneChange({required String phone});

  Future<Result<String>> verifyPhoneChange({required String code});

  Future<Result<String>> resendPhoneChangeCode();
}
