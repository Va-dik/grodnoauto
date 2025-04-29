// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActiveTicketModelImpl _$$ActiveTicketModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ActiveTicketModelImpl(
      ticket: TicketModel.fromJson(json['ticket'] as Map<String, dynamic>),
      completionStatus: json['completionStatus'] as String,
    );

Map<String, dynamic> _$$ActiveTicketModelImplToJson(
        _$ActiveTicketModelImpl instance) =>
    <String, dynamic>{
      'ticket': instance.ticket,
      'completionStatus': instance.completionStatus,
    };
