import 'package:freezed_annotation/freezed_annotation.dart';
part 'appeal_history_model.freezed.dart';
part 'appeal_history_model.g.dart';

@freezed
sealed class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String sender,
    required String messageText,
    required String date,
    @Default(false) bool isOperator,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}
