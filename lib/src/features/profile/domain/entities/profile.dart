import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';

@freezed
sealed class Profile with _$Profile {
  const factory Profile({
    required int id,
    String? firstName,
    String? lastName,
    String? middleName,
    String? phone,
    String? email,
    String? imageUrl,
    @Default(false) bool consent1,
    @Default(false) bool consent2,
    @Default(false) bool consent3,
  }) = _Profile;
}

@freezed
sealed class ProfileCounts with _$ProfileCounts {
  const factory ProfileCounts({
    @Default(0) int wishlist,
    @Default(0) int tickets,
    @Default(0) int cars,
  }) = _ProfileCounts;
}
