part of 'orders_bloc.dart';

@freezed
sealed class OrdersEvent with _$OrdersEvent {
  const factory OrdersEvent.loadOrders() = _LoadOrders;
  const factory OrdersEvent.loadOrder(int id) = _LoadOrder;
  const factory OrdersEvent.createOrder(CreateOrderInput input) = _CreateOrder;
  const factory OrdersEvent.createModalOrder(CreateModalOrderInput input) =
      _CreateModalOrder;
  const factory OrdersEvent.addComment(AddOrderCommentInput input) =
      _AddComment;
}
