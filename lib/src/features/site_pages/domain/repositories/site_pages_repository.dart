import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';

abstract interface class SitePagesRepository {
  Future<Result<List<SitePageSummary>>> getPages();

  Future<Result<SitePage>> getPage({required String slug});
}
