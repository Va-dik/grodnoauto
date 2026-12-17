part of 'profile_bloc.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.main({required UserEntity user}) = _MainState;
  const factory ProfileState.loading() = _LoadingState;
  const factory ProfileState.showDialog({
    required MessageDialogModel messageDialogModel,
  }) = _ShowDialogState;
  const factory ProfileState.profile() = _ProfileState;
  const factory ProfileState.notifications() = _NotificationsState;
  const factory ProfileState.myPoints() = _MyPointsState;
  const factory ProfileState.carGarage() = _CarGarageState;
  const factory ProfileState.myRequests() = _MyRequestsState;
  const factory ProfileState.evaluateCarRepair() = _EvaluateCarRepairState;
  const factory ProfileState.supportChat() = _SupportChatState;
  const factory ProfileState.signOut() = _SignOutState;
}
