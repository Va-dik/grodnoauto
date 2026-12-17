part of 'info_bloc.dart';

@freezed
sealed class InfoEvent with _$InfoEvent {
  const factory InfoEvent.loadInfo() = _LoadInfo;
  const factory InfoEvent.loadInfoItem(String slug) = _LoadInfoItem;
}
