import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';

part 'info_response_dto.freezed.dart';
part 'info_response_dto.g.dart';

DateTime? _dateTimeFromJson(Object? value) =>
    value is String ? DateTime.tryParse(value) : null;

@freezed
sealed class InfoItemDto with _$InfoItemDto {
  const factory InfoItemDto({
    required int id,
    required String name,
    required String slug,
    String? description,
    @JsonKey(name: 'short_description') String? shortDescription,
    String? image,
    @JsonKey(name: 'constructor_page_link') String? constructorPageLink,
    @JsonKey(name: 'created_at', fromJson: _dateTimeFromJson)
    DateTime? createdAt,
  }) = _InfoItemDto;

  factory InfoItemDto.fromJson(Map<String, dynamic> json) =>
      _$InfoItemDtoFromJson(json);
}

@freezed
sealed class InfoListResponseDto with _$InfoListResponseDto {
  const factory InfoListResponseDto({
    required bool success,
    InfoListDataDto? data,
    String? message,
  }) = _InfoListResponseDto;

  factory InfoListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InfoListResponseDtoFromJson(json);
}

@freezed
sealed class InfoListDataDto with _$InfoListDataDto {
  const factory InfoListDataDto({
    @Default([]) List<InfoItemDto> discounts,
    @Default([]) List<InfoItemDto> news,
  }) = _InfoListDataDto;

  factory InfoListDataDto.fromJson(Map<String, dynamic> json) =>
      _$InfoListDataDtoFromJson(json);
}

@freezed
sealed class InfoDetailResponseDto with _$InfoDetailResponseDto {
  const factory InfoDetailResponseDto({
    required bool success,
    InfoDetailDataDto? data,
    String? message,
  }) = _InfoDetailResponseDto;

  factory InfoDetailResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InfoDetailResponseDtoFromJson(json);
}

@freezed
sealed class InfoDetailDataDto with _$InfoDetailDataDto {
  const factory InfoDetailDataDto({
    required String type,
    required Map<String, dynamic> item,
  }) = _InfoDetailDataDto;

  factory InfoDetailDataDto.fromJson(Map<String, dynamic> json) =>
      _$InfoDetailDataDtoFromJson(json);
}

extension InfoItemDtoMapper on InfoItemDto {
  InfoItem toEntity(InfoItemType type) => InfoItem(
    id: id,
    name: name,
    slug: slug,
    type: type,
    description: description,
    shortDescription: shortDescription,
    image: image,
    constructorPageLink: constructorPageLink,
    createdAt: createdAt,
  );
}
