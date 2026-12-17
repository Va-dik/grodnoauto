import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/auth/data/dto/user_dto.dart';
import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';
import 'package:grodno_sto/src/features/auth/data/utils/auth_response_diagnostics.dart';

void main() {
  test('maps API name fields to the user name fields', () {
    final user = UserDto.fromJson({
      'id': 1,
      'name': 'Иван',
      'first_name': 'Иванов',
      'phone': '+375291234567',
      'bonus_balance': '0.00',
    }).toEntity();

    expect(user.lastName, 'Иван');
    expect(user.firstName, 'Иванов');
    expect(user.bonusBalance, '0.00');
  });

  test('converts numeric bonus balance values to displayable strings', () {
    final user = UserDto.fromJson({
      'id': 1,
      'name': 'Иван',
      'first_name': 'Иванов',
      'phone': '+375291234567',
      'bonus_balance': 12.5,
    }).toEntity();

    expect(user.bonusBalance, '12.5');
  });

  test('reads the documented refresh token and expiry fields', () {
    final token = JwtTokenModel.fromJson({
      'access_token': 'jwt-token',
      'token_type': 'bearer',
      'expires_in': 3600,
    });

    expect(token.accessToken, 'jwt-token');
    expect(token.expiresIn, 3600);
  });

  test(
    'summarizes auth responses without logging token or personal values',
    () {
      final summary = AuthResponseDiagnostics.summarize({
        'access_token': 'secret-access',
        'refresh_token': 'secret-refresh',
        'expires_in': 3600,
        'user': {'phone': '+375291234567', 'name': 'Private Name'},
        'message': 'Token rejected',
      });

      expect(summary, contains('access_token'));
      expect(summary, contains('refresh_token'));
      expect(summary, contains('expires_in'));
      expect(summary, contains('Token rejected'));
      expect(summary, isNot(contains('secret-access')));
      expect(summary, isNot(contains('secret-refresh')));
      expect(summary, isNot(contains('+375291234567')));
      expect(summary, isNot(contains('Private Name')));
    },
  );
}
