import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/appeal_history/presentation/widgets/ask_question_bottom_sheet.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/add_order_comment_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/orders/domain/repositories/orders_repository.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';

void main() {
  testWidgets(
    'closes the sheet and reloads the order after sending a question',
    (tester) async {
      final order = const Order(id: 12, name: 'Заявка', type: 1);
      final repository = _FakeOrdersRepository(order);
      final bloc = OrdersBloc(ordersRepository: repository);
      addTearDown(bloc.close);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  builder: (_) => BlocProvider.value(
                    value: bloc,
                    child: AskQuestionBottomSheet(order: order),
                  ),
                ),
                child: const Text('Открыть'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Открыть'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Нужна консультация');
      await tester.tap(find.text('Отправить'));
      await tester.pumpAndSettle();

      expect(repository.addCommentCalls, 1);
      expect(repository.getOrderCalls, 1);
      expect(find.text('Задать вопрос'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}

final class _FakeOrdersRepository implements OrdersRepository {
  _FakeOrdersRepository(this.order);

  final Order order;
  int addCommentCalls = 0;
  int getOrderCalls = 0;

  @override
  Future<Result<bool>> addComment({required AddOrderCommentInput input}) async {
    addCommentCalls++;
    return const Result.success(data: true);
  }

  @override
  Future<Result<Order>> createModalOrder({
    required CreateModalOrderInput input,
  }) async => throw UnimplementedError();

  @override
  Future<Result<Order>> createOrder({required CreateOrderInput input}) async =>
      throw UnimplementedError();

  @override
  Future<Result<Order>> getOrder({required int id}) async {
    getOrderCalls++;
    return Result.success(data: order);
  }

  @override
  Future<Result<List<Order>>> getOrders() async =>
      const Result.success(data: []);
}
