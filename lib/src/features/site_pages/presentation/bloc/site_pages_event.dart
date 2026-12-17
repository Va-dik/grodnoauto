part of 'site_pages_bloc.dart';

@freezed
sealed class SitePagesEvent with _$SitePagesEvent {
  const factory SitePagesEvent.loadPages({
    @Default(false) bool showInServicesOnly,
  }) = _LoadPages;

  const factory SitePagesEvent.loadPage(String slug) = _LoadPage;
}
