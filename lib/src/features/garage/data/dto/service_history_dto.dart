import 'package:grodno_sto/src/features/garage/domain/entities/service_history_entry.dart';

class ServiceHistoryEntryDto {
  const ServiceHistoryEntryDto({
    required this.dateOrder,
    required this.typeOrder,
    required this.requestOrder,
    required this.file,
    required this.cost,
  });

  final String dateOrder;
  final String typeOrder;
  final String requestOrder;
  final String? file;
  final String? cost;

  factory ServiceHistoryEntryDto.fromJson(Map<String, dynamic> json) =>
      ServiceHistoryEntryDto(
        dateOrder: _stringValue(json['date_order']),
        typeOrder: _stringValue(json['type_order']),
        requestOrder: _stringValue(json['request_order']),
        file: _optionalString(json['file']),
        cost: _optionalString(json['cost']),
      );

  ServiceHistoryEntry toEntity() => ServiceHistoryEntry(
    date: dateOrder,
    serviceCenter: typeOrder,
    title: requestOrder,
    file: file,
    cost: cost,
  );
}

class ServiceHistoryResponseDto {
  const ServiceHistoryResponseDto({required this.data});

  final List<ServiceHistoryEntryDto> data;

  factory ServiceHistoryResponseDto.fromJson(Object? json) {
    final Object? rawData;
    if (json is List<dynamic>) {
      rawData = json;
    } else if (json is Map<String, dynamic> && json.containsKey('data')) {
      rawData = json['data'];
    } else {
      throw const FormatException('Invalid car service history response.');
    }

    if (rawData == null) {
      return const ServiceHistoryResponseDto(data: []);
    }
    if (rawData is! List<dynamic>) {
      throw const FormatException('Invalid car service history data.');
    }

    return ServiceHistoryResponseDto(
      data: rawData.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException('Invalid car service history item.');
        }
        return ServiceHistoryEntryDto.fromJson(item);
      }).toList(),
    );
  }
}

String _stringValue(Object? value) => value?.toString() ?? '';

String? _optionalString(Object? value) {
  if (value == null) return null;
  final result = value.toString().trim();
  return result.isEmpty ? null : result;
}
