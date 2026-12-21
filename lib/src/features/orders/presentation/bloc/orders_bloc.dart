import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/add_order_comment_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/orders/domain/repositories/orders_repository.dart';

part 'orders_event.dart';
part 'orders_state.dart';
part 'orders_bloc.freezed.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc({required this.ordersRepository})
    : super(const OrdersState.initial()) {
    on<OrdersEvent>((event, emit) async {
      await event.when(
        loadOrders: () => _loadOrders(emit),
        loadOrder: (id) => _loadOrder(id, emit),
        refreshOrders: () => _refreshOrders(emit),
        refreshOrder: (id) => _refreshOrder(id, emit),
        createOrder: (input) => _createOrder(input, emit),
        createModalOrder: (input) => _createModalOrder(input, emit),
        addComment: (input) => _addComment(input, emit),
      );
    });
  }

  final OrdersRepository ordersRepository;

  // События конкурентны: без флага двойной тап создаёт две заявки.
  bool _submitting = false;

  // Тихие обновления по Pusher склеиваются, чтобы серия событий не
  // давала серию запросов, а устаревший ответ не перекрывал свежий.
  bool _refreshingOrders = false;
  bool _refreshOrdersQueued = false;
  bool _refreshingOrder = false;
  bool _refreshOrderQueued = false;

  Future<void> _loadOrders(Emitter<OrdersState> emit) async {
    emit(const OrdersState.loading());
    final result = await ordersRepository.getOrders();
    result.when(
      success: (orders) => emit(OrdersState.ready(orders)),
      failure: (message) => emit(OrdersState.error(message)),
    );
  }

  Future<void> _loadOrder(int id, Emitter<OrdersState> emit) async {
    emit(const OrdersState.loading());
    final result = await ordersRepository.getOrder(id: id);
    result.when(
      success: (order) => emit(OrdersState.orderReady(order)),
      failure: (message) => emit(OrdersState.error(message)),
    );
  }

  Future<void> _refreshOrders(Emitter<OrdersState> emit) async {
    // Тихое обновление имеет смысл только поверх уже показанного списка:
    // в чате (orderReady) список не трогаем, чтобы не сбить экран.
    final isListShown = state.maybeWhen(ready: (_) => true, orElse: () => false);
    if (!isListShown) return;
    if (_refreshingOrders) {
      _refreshOrdersQueued = true;
      return;
    }
    _refreshingOrders = true;
    try {
      do {
        _refreshOrdersQueued = false;
        final result = await ordersRepository.getOrders();
        // Пока ходили в сеть, пользователь мог открыть чат — тогда
        // список уже не на экране и состояние перекрывать нельзя.
        final stillList = state.maybeWhen(
          ready: (_) => true,
          orElse: () => false,
        );
        if (!stillList) return;
        result.when(
          success: (orders) => emit(OrdersState.ready(orders)),
          // Ошибка тихого обновления не уводит экран в error:
          // остаётся прежний список, следующее событие перечитает снова.
          failure: (_) {},
        );
      } while (_refreshOrdersQueued);
    } finally {
      _refreshingOrders = false;
    }
  }

  Future<void> _refreshOrder(int id, Emitter<OrdersState> emit) async {
    final isThisOrderOpen = state.maybeWhen(
      orderReady: (order) => order.id == id,
      orElse: () => false,
    );
    if (!isThisOrderOpen) return;
    if (_refreshingOrder) {
      _refreshOrderQueued = true;
      return;
    }
    _refreshingOrder = true;
    try {
      do {
        _refreshOrderQueued = false;
        final result = await ordersRepository.getOrder(id: id);
        final stillOpen = state.maybeWhen(
          orderReady: (order) => order.id == id,
          orElse: () => false,
        );
        if (!stillOpen) return;
        result.when(
          success: (order) => emit(OrdersState.orderReady(order)),
          failure: (_) {},
        );
      } while (_refreshOrderQueued);
    } finally {
      _refreshingOrder = false;
    }
  }

  Future<void> _createOrder(
    CreateOrderInput input,
    Emitter<OrdersState> emit,
  ) async {
    if (_submitting) return;
    _submitting = true;
    try {
      emit(const OrdersState.submitting());
      final result = await ordersRepository.createOrder(input: input);
      result.when(
        success: (order) => emit(OrdersState.created(order)),
        failure: (message) => emit(OrdersState.error(message)),
      );
    } finally {
      _submitting = false;
    }
  }

  Future<void> _createModalOrder(
    CreateModalOrderInput input,
    Emitter<OrdersState> emit,
  ) async {
    if (_submitting) return;
    _submitting = true;
    try {
      emit(const OrdersState.submitting());
      final result = await ordersRepository.createModalOrder(input: input);
      result.when(
        success: (order) => emit(OrdersState.created(order)),
        failure: (message) => emit(OrdersState.error(message)),
      );
    } finally {
      _submitting = false;
    }
  }

  Future<void> _addComment(
    AddOrderCommentInput input,
    Emitter<OrdersState> emit,
  ) async {
    if (_submitting) return;
    _submitting = true;
    try {
      emit(const OrdersState.submitting());
      final result = await ordersRepository.addComment(input: input);
      result.when(
        success: (_) => emit(OrdersState.commentAdded(input.ticketId)),
        failure: (message) => emit(OrdersState.error(message)),
      );
    } finally {
      _submitting = false;
    }
  }
}
