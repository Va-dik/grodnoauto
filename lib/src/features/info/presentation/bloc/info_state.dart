part of 'info_bloc.dart';

@freezed
sealed class InfoState with _$InfoState {
  const factory InfoState.initial() = _Initial;
  const factory InfoState.loading() = _Loading;
  const factory InfoState.error(String message) = _Error;
  const factory InfoState.listLoaded(List<InfoItem> items) = _ListLoaded;
  const factory InfoState.itemLoaded(InfoItem item) = _ItemLoaded;
}
