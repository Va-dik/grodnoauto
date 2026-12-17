import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/car_model/car_model.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/ticket_model.dart';

part 'history_ticket_model.freezed.dart';
part 'history_ticket_model.g.dart';

@freezed
sealed class HistoryTicketModel with _$HistoryTicketModel {
  const factory HistoryTicketModel({
    required String id,
    required String title,
    required String date,
    required double price,
    required CarModel car,
  }) = _HistoryTicketModel;

  factory HistoryTicketModel.fromJson(Map<String, dynamic> json) =>
      _$HistoryTicketModelFromJson(json);
}
