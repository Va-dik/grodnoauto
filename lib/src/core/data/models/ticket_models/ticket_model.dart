import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/car_model/car_model.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';

part 'ticket_model.freezed.dart';
part 'ticket_model.g.dart';

@freezed
sealed class TicketModel with _$TicketModel {
  const factory TicketModel({
    required String id,
    required String title,
    required String date,
    required double price,
    required CarModel car,
    required ServiceCenterModel serviceCenter,
  }) = _TicketModel;

  factory TicketModel.fromJson(Map<String, dynamic> json) =>
      _$TicketModelFromJson(json);
}
