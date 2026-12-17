import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/site_settings/domain/entities/site_settings.dart';

abstract interface class SiteSettingsRepository {
  Future<Result<SiteSettings>> getSettings();
}
