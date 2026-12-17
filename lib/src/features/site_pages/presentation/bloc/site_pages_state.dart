part of 'site_pages_bloc.dart';

@freezed
sealed class SitePagesState with _$SitePagesState {
  const factory SitePagesState.initial() = _Initial;

  const factory SitePagesState.loading() = _Loading;

  const factory SitePagesState.error(String message) = _Error;

  const factory SitePagesState.listLoaded(List<SitePageSummary> pages) =
      _ListLoaded;

  const factory SitePagesState.pageLoaded(SitePage page) = _PageLoaded;
}
