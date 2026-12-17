import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/ticket_model.dart';

part 'active_ticket_model.freezed.dart';
part 'active_ticket_model.g.dart';

@freezed
sealed class ActiveTicketModel with _$ActiveTicketModel {
  const factory ActiveTicketModel({
    required TicketModel ticket,
    required String completionStatus,
  }) = _ActiveTicketModel;

  factory ActiveTicketModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveTicketModelFromJson(json);
}
