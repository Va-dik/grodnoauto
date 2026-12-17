// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HistoryTicketModel _$HistoryTicketModelFromJson(Map<String, dynamic> json) =>
    _HistoryTicketModel(
      id: json['id'] as String,
      title: json['title'] as String,
      date: json['date'] as String,
      price: (json['price'] as num).toDouble(),
      car: CarModel.fromJson(json['car'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HistoryTicketModelToJson(_HistoryTicketModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date': instance.date,
      'price': instance.price,
      'car': instance.car,
    };
