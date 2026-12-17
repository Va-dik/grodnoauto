part of 'orders_bloc.dart';

@freezed
sealed class OrdersState with _$OrdersState {
  const factory OrdersState.initial() = _Initial;
  const factory OrdersState.loading() = _Loading;
  const factory OrdersState.ready(List<Order> orders) = _Ready;
  const factory OrdersState.orderReady(Order order) = _OrderReady;
  const factory OrdersState.submitting() = _Submitting;
  const factory OrdersState.created(Order order) = _Created;
  const factory OrdersState.commentAdded(int ticketId) = _CommentAdded;
  const factory OrdersState.error(String message) = _Error;
}
