import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/add_order_comment_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';

abstract interface class OrdersRepository {
  Future<Result<List<Order>>> getOrders();

  Future<Result<Order>> getOrder({required int id});

  Future<Result<Order>> createOrder({required CreateOrderInput input});

  Future<Result<Order>> createModalOrder({
    required CreateModalOrderInput input,
  });

  Future<Result<bool>> addComment({required AddOrderCommentInput input});
}
