import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/site_settings/data/dto/site_settings_response_dto.dart';

void main() {
  test('maps all editable site contact settings', () {
    final settings = SiteSettingsResponseDto.fromJson({
      'success': true,
      'data': {
        'settings': {
          'phone': '+375 (15) 255-00-01',
          'short_number': '7792',
          'consultation_phone': '+375 (15) 255-00-02',
          'feedback_phone_1': '+375 (29) 780-10-08',
          'feedback_phone_2': '+375 (29) 246-54-50',
          'email_service': 'service@example.by',
          'email_marketing': 'marketing@example.by',
          'address': 'г. Гродно, тестовый адрес',
          'work_time': 'с 09:00 по 18:00',
          'copyright_text': '© 2026',
          'legal_info': 'Юридическая информация',
        },
      },
    }).data!.settings!.toEntity();

    expect(settings.phone, '+375 (15) 255-00-01');
    expect(settings.shortNumber, '7792');
    expect(settings.consultationPhone, '+375 (15) 255-00-02');
    expect(settings.feedbackPhone1, '+375 (29) 780-10-08');
    expect(settings.feedbackPhone2, '+375 (29) 246-54-50');
    expect(settings.emailService, 'service@example.by');
    expect(settings.emailMarketing, 'marketing@example.by');
    expect(settings.address, 'г. Гродно, тестовый адрес');
    expect(settings.workTime, 'с 09:00 по 18:00');
    expect(settings.copyrightText, '© 2026');
    expect(settings.legalInfo, 'Юридическая информация');
  });

  test('uses documented defaults for blank settings', () {
    final settings = SiteSettingsResponseDto.fromJson({
      'success': true,
      'data': {
        'settings': {'phone': '', 'address': null},
      },
    }).data!.settings!.toEntity();

    expect(settings.phone, '+375 (15) 255-00-00');
    expect(settings.address, 'г. Гродно, пр-кт. Космонавтов, 68');
  });
}
