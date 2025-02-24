import 'package:freezed_annotation/freezed_annotation.dart';

part 'navigation_model.freezed.dart';

@freezed
class NavigationModel with _$NavigationModel {
  const factory NavigationModel({
    @Default(0) int currentPage,
  }) = _NavigationModel;
}
