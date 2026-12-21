part of 'orders_bloc.dart';

@freezed
sealed class OrdersEvent with _$OrdersEvent {
  const factory OrdersEvent.loadOrders() = _LoadOrders;
  const factory OrdersEvent.loadOrder(int id) = _LoadOrder;

  /// Тихое перечитывание списка по событию Pusher: без loading,
  /// при ошибке текущий список остаётся на экране.
  const factory OrdersEvent.refreshOrders() = _RefreshOrders;

  /// Тихое перечитывание открытой заявки (чата) по событию Pusher.
  const factory OrdersEvent.refreshOrder(int id) = _RefreshOrder;
  const factory OrdersEvent.createOrder(CreateOrderInput input) = _CreateOrder;
  const factory OrdersEvent.createModalOrder(CreateModalOrderInput input) =
      _CreateModalOrder;
  const factory OrdersEvent.addComment(AddOrderCommentInput input) =
      _AddComment;
}
