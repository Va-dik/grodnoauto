// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveTicketModel _$ActiveTicketModelFromJson(Map<String, dynamic> json) =>
    _ActiveTicketModel(
      ticket: TicketModel.fromJson(json['ticket'] as Map<String, dynamic>),
      completionStatus: json['completionStatus'] as String,
    );

Map<String, dynamic> _$ActiveTicketModelToJson(_ActiveTicketModel instance) =>
    <String, dynamic>{
      'ticket': instance.ticket,
      'completionStatus': instance.completionStatus,
    };
