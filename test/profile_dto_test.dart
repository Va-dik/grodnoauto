import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/profile/data/dto/change_profile_request_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/phone_change_request_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/profile_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/update_consent_request_dto.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_change_input.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_consent.dart';

void main() {
  test('maps profile API user fields and consent values to domain', () {
    final profile = ProfileDto.fromJson({
      'id': 12,
      'name': 'Иван',
      'first_name': 'Иванов',
      'middle_name': 'Иванович',
      'phone': '+375291234567',
      'email': 'ivan@example.com',
      'image': 'https://example.com/avatar.jpg',
      'consent1': true,
      'consent2': 1,
      'consent3': 'true',
    }).toEntity();

    expect(profile.id, 12);
    expect(profile.firstName, 'Иван');
    expect(profile.lastName, 'Иванов');
    expect(profile.middleName, 'Иванович');
    expect(profile.consent1, isTrue);
    expect(profile.consent2, isTrue);
    expect(profile.consent3, isTrue);
  });

  test('parses profile counters with defaults for missing values', () {
    final counts = ProfileCountsDto.fromJson({'wishlist': 3, 'tickets': 5})
        .toEntity();

    expect(counts.wishlist, 3);
    expect(counts.tickets, 5);
    expect(counts.cars, 0);
  });

  test('serializes consent update using API field names', () {
    final request = ProfileConsent.consent2.toDto(true);

    expect(request.toJson(), {'name': 'consent2', 'value': true});
  });

  test('serializes full name and middle name change scenarios', () {
    final fullName = const ProfileChangeInput.name(
      firstName: 'Иван',
      lastName: 'Иванов',
    ).toDto();
    final middleName = const ProfileChangeInput.middleName(
      middleName: 'Иванович',
    ).toDto();

    expect(fullName.toJson(), {
      'type': 'yes',
      'name': 'Иван',
      'first_name': 'Иванов',
    });
    expect(middleName.toJson(), {'type': 'no', 'middle_name': 'Иванович'});
  });

  test('serializes email and phone change requests', () {
    final email = const ProfileChangeInput.email(email: 'new@example.com')
        .toDto();
    final phone = const PhoneChangeRequestDto(
      type: 'phone',
      phone: '+375291234567',
    );

    expect(email.toJson(), {'type': 'email', 'email': 'new@example.com'});
    expect(phone.toJson(), {'type': 'phone', 'phone': '+375291234567'});
  });
}
