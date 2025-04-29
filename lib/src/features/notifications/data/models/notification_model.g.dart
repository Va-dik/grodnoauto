// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationModelImpl _$$NotificationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationModelImpl(
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String?,
      type: json['type'] as String,
      description: json['description'] as String,
      date: json['date'] as String,
      wasReaded: json['wasReaded'] as bool? ?? false,
    );

Map<String, dynamic> _$$NotificationModelImplToJson(
        _$NotificationModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'imageUrl': instance.imageUrl,
      'type': instance.type,
      'description': instance.description,
      'date': instance.date,
      'wasReaded': instance.wasReaded,
    };
