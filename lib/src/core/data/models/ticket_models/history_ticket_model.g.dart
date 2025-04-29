// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HistoryTicketModelImpl _$$HistoryTicketModelImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoryTicketModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      date: json['date'] as String,
      price: (json['price'] as num).toDouble(),
      car: CarModel.fromJson(json['car'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$HistoryTicketModelImplToJson(
        _$HistoryTicketModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date': instance.date,
      'price': instance.price,
      'car': instance.car,
    };
