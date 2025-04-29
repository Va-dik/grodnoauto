// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appeal_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageModelImpl _$$MessageModelImplFromJson(Map<String, dynamic> json) =>
    _$MessageModelImpl(
      sender: json['sender'] as String,
      messageText: json['messageText'] as String,
      date: json['date'] as String,
      isOperator: json['isOperator'] as bool? ?? false,
    );

Map<String, dynamic> _$$MessageModelImplToJson(_$MessageModelImpl instance) =>
    <String, dynamic>{
      'sender': instance.sender,
      'messageText': instance.messageText,
      'date': instance.date,
      'isOperator': instance.isOperator,
    };
