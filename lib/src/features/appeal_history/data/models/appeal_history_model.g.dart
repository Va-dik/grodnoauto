// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appeal_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageModel _$MessageModelFromJson(Map<String, dynamic> json) =>
    _MessageModel(
      sender: json['sender'] as String,
      messageText: json['messageText'] as String,
      date: json['date'] as String,
      isOperator: json['isOperator'] as bool? ?? false,
    );

Map<String, dynamic> _$MessageModelToJson(_MessageModel instance) =>
    <String, dynamic>{
      'sender': instance.sender,
      'messageText': instance.messageText,
      'date': instance.date,
      'isOperator': instance.isOperator,
    };
