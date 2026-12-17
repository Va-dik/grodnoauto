import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';

class SitePagesResponseDto {
  const SitePagesResponseDto({
    required this.success,
    required this.pages,
    this.message,
  });

  final bool success;
  final List<SitePageSummaryDto> pages;
  final String? message;

  factory SitePagesResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final collection = switch (data) {
      List<dynamic> list => list,
      Map<String, dynamic> map =>
        map['pages'] ?? map['items'] ?? map['data'] ?? const <dynamic>[],
      _ => const <dynamic>[],
    };

    return SitePagesResponseDto(
      success: _asBool(json['success'], fallback: true),
      pages: collection is List
          ? collection
                .whereType<Map<String, dynamic>>()
                .map(SitePageSummaryDto.fromJson)
                .toList()
          : const [],
      message: _asString(json['message']),
    );
  }
}

class SitePageDetailResponseDto {
  const SitePageDetailResponseDto({
    required this.success,
    this.page,
    this.message,
  });

  final bool success;
  final SitePageDto? page;
  final String? message;

  factory SitePageDetailResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final pageData = data is Map<String, dynamic>
        ? data['page'] ?? data['item'] ?? data
        : null;
    final rawPage = pageData is Map<String, dynamic>
        ? {
            ...pageData,
            if (data is Map<String, dynamic> && data['blocks'] != null)
              'blocks': data['blocks'],
          }
        : null;

    return SitePageDetailResponseDto(
      success: _asBool(json['success'], fallback: true),
      page: rawPage is Map<String, dynamic>
          ? SitePageDto.fromJson(rawPage)
          : null,
      message: _asString(json['message']),
    );
  }
}

class SitePageSummaryDto {
  const SitePageSummaryDto({
    required this.id,
    required this.title,
    required this.slug,
    required this.showInServices,
    this.description,
    this.image,
  });

  final int id;
  final String title;
  final String slug;
  final bool showInServices;
  final String? description;
  final String? image;

  factory SitePageSummaryDto.fromJson(Map<String, dynamic> json) =>
      SitePageSummaryDto(
        id: _asInt(json['id']),
        title: _asString(json['title'] ?? json['name']) ?? '',
        slug: _asString(json['slug']) ?? '',
        showInServices: _asBool(
          json['show_in_services'] ?? json['showInServices'],
        ),
        description: _asString(
          json['short_description'] ?? json['description'] ?? json['excerpt'],
        ),
        image: _imageValue(json['image'] ?? json['cover']),
      );

  SitePageSummary toEntity() => SitePageSummary(
    id: id,
    title: title,
    slug: slug,
    showInServices: showInServices,
    description: description,
    image: image,
  );
}

class SitePageDto {
  const SitePageDto({
    required this.id,
    required this.title,
    required this.slug,
    required this.blocks,
    this.description,
    this.image,
  });

  final int id;
  final String title;
  final String slug;
  final List<SitePageBlockDto> blocks;
  final String? description;
  final String? image;

  factory SitePageDto.fromJson(Map<String, dynamic> json) {
    final rawBlocks = json['blocks'] ?? json['content_blocks'] ?? const [];
    final blocks = <SitePageBlockDto>[];

    if (rawBlocks is List) {
      for (final rawBlock in rawBlocks) {
        if (rawBlock is Map<String, dynamic>) {
          blocks.add(SitePageBlockDto.fromJson(rawBlock));
        }
      }
    } else if (rawBlocks is Map<String, dynamic>) {
      for (final entry in rawBlocks.entries) {
        if (entry.value is Map<String, dynamic>) {
          blocks.add(
            SitePageBlockDto.fromJson({
              'type': entry.key,
              ...(entry.value as Map<String, dynamic>),
            }),
          );
        }
      }
    }

    blocks.sort((first, second) {
      final byOrder = first.order.compareTo(second.order);
      return byOrder != 0 ? byOrder : first.id.compareTo(second.id);
    });

    return SitePageDto(
      id: _asInt(json['id']),
      title: _asString(json['title'] ?? json['name']) ?? '',
      slug: _asString(json['slug']) ?? '',
      description: _asString(json['description'] ?? json['content']),
      image: _imageValue(json['image'] ?? json['cover']),
      blocks: blocks,
    );
  }

  SitePage toEntity() => SitePage(
    id: id,
    title: title,
    slug: slug,
    description: description,
    image: image,
    blocks: blocks.map((block) => block.toEntity()).toList(),
  );
}

class SitePageBlockDto {
  const SitePageBlockDto({
    required this.id,
    required this.type,
    required this.order,
    required this.data,
  });

  final int id;
  final String type;
  final int order;
  final Map<String, dynamic> data;

  factory SitePageBlockDto.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final data =
        rawData is Map<String, dynamic>
              ? rawData
              : Map<String, dynamic>.from(json)
          ..remove('id')
          ..remove('type')
          ..remove('order');

    return SitePageBlockDto(
      id: _asInt(json['id']),
      type: _asString(json['type'] ?? json['block_type']) ?? 'unknown',
      order: _asInt(json['order'] ?? json['position']),
      data: data,
    );
  }

  SitePageBlock toEntity() =>
      SitePageBlock(id: id, type: type, order: order, data: data);
}

int _asInt(Object? value) {
  if (value is int) return value;
  return int.tryParse('$value') ?? 0;
}

bool _asBool(Object? value, {bool fallback = false}) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    return switch (value.toLowerCase().trim()) {
      '1' || 'true' || 'yes' || 'on' => true,
      '0' || 'false' || 'no' || 'off' || '' => false,
      _ => fallback,
    };
  }
  return fallback;
}

String? _asString(Object? value) {
  if (value is String && value.trim().isNotEmpty) return value;
  if (value is num) return value.toString();
  return null;
}

String? _imageValue(Object? value) {
  if (value is Map<String, dynamic>) {
    return _asString(value['url'] ?? value['src'] ?? value['path']);
  }
  return _asString(value);
}
