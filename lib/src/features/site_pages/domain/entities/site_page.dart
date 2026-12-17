import 'package:freezed_annotation/freezed_annotation.dart';

part 'site_page.freezed.dart';

@freezed
sealed class SitePageSummary with _$SitePageSummary {
  const factory SitePageSummary({
    required int id,
    required String title,
    required String slug,
    @Default(false) bool showInServices,
    String? description,
    String? image,
  }) = _SitePageSummary;
}

@freezed
sealed class SitePage with _$SitePage {
  const factory SitePage({
    required int id,
    required String title,
    required String slug,
    @Default([]) List<SitePageBlock> blocks,
    String? description,
    String? image,
  }) = _SitePage;
}

@freezed
sealed class SitePageBlock with _$SitePageBlock {
  const factory SitePageBlock({
    required int id,
    required String type,
    required int order,
    @Default({}) Map<String, dynamic> data,
  }) = _SitePageBlock;
}
