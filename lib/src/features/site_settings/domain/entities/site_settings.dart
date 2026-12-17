import 'package:freezed_annotation/freezed_annotation.dart';

part 'site_settings.freezed.dart';

@freezed
sealed class SiteSettings with _$SiteSettings {
  const factory SiteSettings({
    @Default('+375 (15) 255-00-00') String phone,
    @Default('7791') String shortNumber,
    @Default('+375 (15) 255-00-00') String consultationPhone,
    @Default('+375 (29) 780-10-07') String feedbackPhone1,
    @Default('+375 (29) 246-54-49') String feedbackPhone2,
    @Default('autoservis@grodnoauto.by') String emailService,
    @Default('market@grodnoauto.by') String emailMarketing,
    @Default('г. Гродно, пр-кт. Космонавтов, 68') String address,
    @Default('с 08:00 по 20:00,\nбез выходных') String workTime,
    @Default('© 2000-2025. Все права защищены.') String copyrightText,
    @Default('') String legalInfo,
  }) = _SiteSettings;
}
