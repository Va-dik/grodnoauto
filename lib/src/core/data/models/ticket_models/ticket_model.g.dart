// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TicketModelImpl _$$TicketModelImplFromJson(Map<String, dynamic> json) =>
    _$TicketModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      date: json['date'] as String,
      price: (json['price'] as num).toDouble(),
      car: CarModel.fromJson(json['car'] as Map<String, dynamic>),
      serviceCenter: ServiceCenterModel.fromJson(
          json['serviceCenter'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TicketModelImplToJson(_$TicketModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date': instance.date,
      'price': instance.price,
      'car': instance.car,
      'serviceCenter': instance.serviceCenter,
    };
