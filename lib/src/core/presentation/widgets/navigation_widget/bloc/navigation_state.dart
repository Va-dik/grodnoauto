// freezed
part of 'navigation_bloc.dart';

@freezed
sealed class NavigationState with _$NavigationState {
  const factory NavigationState.initial() = _NavigationStateInitial;
  const factory NavigationState.ready({required NavigationModel navigation}) = _NavigationStateReady;

}