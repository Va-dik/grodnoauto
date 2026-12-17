// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TicketModel _$TicketModelFromJson(Map<String, dynamic> json) => _TicketModel(
  id: json['id'] as String,
  title: json['title'] as String,
  date: json['date'] as String,
  price: (json['price'] as num).toDouble(),
  car: CarModel.fromJson(json['car'] as Map<String, dynamic>),
  serviceCenter: ServiceCenterModel.fromJson(
    json['serviceCenter'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$TicketModelToJson(_TicketModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date': instance.date,
      'price': instance.price,
      'car': instance.car,
      'serviceCenter': instance.serviceCenter,
    };
