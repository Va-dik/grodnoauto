import 'package:freezed_annotation/freezed_annotation.dart';

part 'result.freezed.dart';

@freezed
sealed class Result<T> with _$Result<T> {
  const factory Result.success({required T data}) = _SuccessResult;
  const factory Result.failure({required String message}) = _FailureResult;
}
