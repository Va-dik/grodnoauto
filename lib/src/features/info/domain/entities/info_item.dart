import 'package:freezed_annotation/freezed_annotation.dart';

part 'info_item.freezed.dart';

enum InfoItemType { discount, blog }

@freezed
sealed class InfoItem with _$InfoItem {
  const factory InfoItem({
    required int id,
    required String name,
    required String slug,
    required InfoItemType type,
    String? description,
    String? shortDescription,
    String? image,
    String? constructorPageLink,
    DateTime? createdAt,
  }) = _InfoItem;

  const InfoItem._();

  String get previewDescription =>
      shortDescription?.trim().isNotEmpty == true
      ? shortDescription!
      : description ?? '';
}
