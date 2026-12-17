import 'package:freezed_annotation/freezed_annotation.dart';
part 'message_dialog_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
sealed class MessageDialogModel with _$MessageDialogModel {
  const factory MessageDialogModel.success({
    @Default('Успех') String title,
    required String description,
  }) = _MessageDialogSuccessModel;

  const factory MessageDialogModel.error({
    @Default('Ошибка') String title,
    required String description,
  }) = _MessageDialogErrorModel;
}
