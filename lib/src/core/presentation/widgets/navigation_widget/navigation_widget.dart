import 'dart:async';

import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/bloc/navigation_bloc.dart';
import 'package:grodno_sto/src/features/garage/data/datasources/remote/garage_remote_data_source.dart';
import 'package:grodno_sto/src/features/garage/data/repositories/garage_repository_impl.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_bloc.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:grodno_sto/src/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/pages/catalog_page.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_app_bar.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/auth_page/auth_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/main/presentation/pages/main_page.dart';
// import 'package:grodno_sto/src/features/my_applications/presentation/pages/my_applications_page.dart'; // заявки скрыты
import 'package:grodno_sto/src/features/notifications/data/datasources/remote/notification_remote_data_source.dart';
import 'package:grodno_sto/src/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:grodno_sto/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:grodno_sto/src/features/notifications/push/push_notification_service.dart';
import 'package:grodno_sto/src/features/notifications/presentation/pages/notifications_page.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:grodno_sto/src/features/profile_nav_bar/presentation/pages/profile_nav_bar_page.dart';
import 'package:grodno_sto/src/features/realtime/presentation/bloc/profile_counters_cubit.dart';
import 'package:grodno_sto/src/features/realtime/pusher_realtime_service.dart';

class NavigationWidget extends StatelessWidget {
  const NavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final startsAsGuest = context.read<SmsAuthBloc>().state.maybeWhen(
      guest: () => true,
      orElse: () => false,
    );
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) {
            final bloc = NotificationsBloc(
              repository: NotificationRepositoryImpl(
                remoteDataSource: NotificationRemoteDataSourceImpl(
                  apiClient: apiClient,
                ),
              ),
            );
            if (!startsAsGuest) bloc.add(const NotificationsEvent.load());
            return bloc;
          },
        ),
        BlocProvider(
          create: (_) {
            final bloc = OrdersBloc(
              ordersRepository: OrdersRepositoryImpl(
                remoteDataSource: OrdersRemoteDataSourceImpl(
                  apiClient: apiClient,
                ),
              ),
            );
            if (!startsAsGuest) bloc.add(const OrdersEvent.loadOrders());
            return bloc;
          },
        ),
        BlocProvider(
          create: (_) => ProfileCountersCubit(apiClient: apiClient),
        ),
        BlocProvider(
          create: (_) {
            final bloc = GarageBloc(
              repository: GarageRepositoryImpl(
                remoteDataSource: GarageRemoteDataSourceImpl(
                  apiClient: apiClient,
                ),
              ),
            );
            if (!startsAsGuest) bloc.add(const GarageEvent.loadGarage());
            return bloc;
          },
        ),
      ],
      child: _RealtimeConnector(
        child: BlocListener<SmsAuthBloc, SmsAuthState>(
        listenWhen: (previous, current) =>
            previous.maybeWhen(guest: () => true, orElse: () => false) &&
            current.maybeWhen(unauthenticated: () => true, orElse: () => false),
        listener: (context, state) async {
          await Navigator.push<void>(
            context,
            MaterialPageRoute<void>(builder: (_) => const AuthPage()),
          );
          if (!context.mounted) return;

          final authBloc = context.read<SmsAuthBloc>();
          final isAuthenticated = authBloc.state.maybeWhen(
            authenticated: (_) => true,
            orElse: () => false,
          );
          if (!isAuthenticated) {
            authBloc.add(const SmsAuthEvent.checkAuth());
          }
        },
        child: BlocListener<SmsAuthBloc, SmsAuthState>(
          listenWhen: (previous, current) =>
              (previous.maybeWhen(loading: () => true, orElse: () => false) &&
                  current.maybeWhen(
                    unauthenticated: () => true,
                    orElse: () => false,
                  )) ||
              (previous.maybeWhen(guest: () => true, orElse: () => false) &&
                  current.maybeWhen(
                    registration: () => true,
                    orElse: () => false,
                  )),
          listener: (context, state) {
            Navigator.pushAndRemoveUntil<void>(
              context,
              MaterialPageRoute<void>(builder: (_) => const AuthPage()),
              (route) => false,
            );
          },
          child: BlocBuilder<SmsAuthBloc, SmsAuthState>(
            builder: (context, authState) {
              // Гость во всех состояниях, кроме подтверждённой сессии:
              // codeSent/failure посреди SMS-входа не должны показывать
              // авторизованные вкладки (данные предыдущего аккаунта).
              final isGuest = authState.maybeWhen(
                authenticated: (_) => false,
                orElse: () => true,
              );
              return BlocProvider<NavigationBloc>(
                create: (context) =>
                    NavigationBloc()
                      ..add(const NavigationEvent.changePage(pageIndex: 0)),
                child: BlocProvider<CatalogBloc>(
                  create: (_) => CatalogBloc(
                    catalogRepository: CatalogRepositoryImpl(
                      remoteDataSource: CatalogRemoteDataSourceImpl(
                        apiClient: ApiClient(),
                      ),
                    ),
                  )..add(const CatalogEvent.loadCatalog()),
                  child: BlocBuilder<NavigationBloc, NavigationState>(
                    builder: (context, state) => state.when(
                      // Начальное состояние (инициализация блока)
                      initial: () => const SizedBox(),
                      // Состояние, при котором данные загружены
                      ready: (navigation) => Scaffold(
                        appBar: navigation.currentPage == 1
                            ? const CatalogAppBar(title: 'Каталог')
                            : null,
                        bottomNavigationBar:
                            BlocBuilder<NotificationsBloc, NotificationsState>(
                              builder: (context, notificationsState) {
                                final unreadCount = isGuest
                                    ? 0
                                    : notificationsState.maybeWhen(
                                        ready: (page, _, _, _, _) =>
                                            page.unreadCount,
                                        orElse: () => 0,
                                      );
                                return AdaptiveContent(
                                  maxWidth: AdaptiveLayout.bottomBarMaxWidth,
                                  child: Padding(
                                  // Боковые отступы: крайние иконки и подписи не впритык к краям.
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  child: BottomBar(
                                    onTap: (value) =>
                                        context.read<NavigationBloc>().add(
                                          NavigationEvent.changePage(
                                            pageIndex: value,
                                          ),
                                        ),
                                    selectedIndex: navigation.currentPage,
                                    // Распределение — по всей ширине (по
                                    // умолчанию пакета), активная кнопка
                                    // шире за счёт itemPadding ниже.
                                    // Отступ внутри вкладки: у активной
                                    // «пилюли» по бокам просторнее (было 4).
                                    // Больше 14 нельзя: активные
                                    // «Уведомления» + три неактивные вкладки
                                    // перестанут влезать в узкий экран.
                                    itemPadding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 14,
                                    ),
                                    items: [
                                      const BottomBarItem(
                                        icon: Icon(Icons.home),
                                        title: Text('Главная'),
                                        activeColor: Colors.black,
                                        backgroundColorOpacity: 1,
                                        activeIconColor: Colors.white,
                                        activeTitleColor: Colors.white,
                                      ),
                                      const BottomBarItem(
                                        icon: Icon(Icons.list),
                                        title: Text('Каталог'),
                                        activeColor: Colors.black,
                                        backgroundColorOpacity: 1,
                                        activeIconColor: Colors.white,
                                        activeTitleColor: Colors.white,
                                      ),
                                      // Заявки временно скрыты (2026-12-19):
                                      // вкладка и её страница в IndexedStack
                                      // ниже закомментированы парой, чтобы
                                      // индексы остальных вкладок совпадали.
                                      // BottomBarItem(
                                      //   icon: _iconWithCount(
                                      //     Icons.assignment_outlined,
                                      //     isGuest
                                      //         ? 0
                                      //         : context.select<
                                      //             ProfileCountersCubit,
                                      //             int
                                      //           >(
                                      //             (cubit) =>
                                      //                 cubit.state.ticketsCount,
                                      //           ),
                                      //   ),
                                      //   title: const Text('Заявки'),
                                      //   activeColor: Colors.black,
                                      //   backgroundColorOpacity: 1,
                                      //   activeIconColor: Colors.white,
                                      //   activeTitleColor: Colors.white,
                                      // ),
                                      BottomBarItem(
                                        icon: _iconWithCount(
                                          Icons.notifications_outlined,
                                          unreadCount,
                                        ),
                                        title: const Text('Уведомления'),
                                        activeColor: Colors.black,
                                        backgroundColorOpacity: 1,
                                        activeIconColor: Colors.white,
                                        activeTitleColor: Colors.white,
                                      ),
                                      const BottomBarItem(
                                        icon: Icon(Icons.person),
                                        title: Text('Профиль'),
                                        activeColor: Colors.black,
                                        backgroundColorOpacity: 1,
                                        activeIconColor: Colors.white,
                                        activeTitleColor: Colors.white,
                                      ),
                                    ],
                                  ),
                                ));
                              },
                            ),
                        body: SafeArea(
                          child: IndexedStack(
                            index: navigation.currentPage,
                            children: [
                              const MainPage(),
                              const CatalogTab(),
                              // Страница заявок — пара к закомментированной
                              // вкладке «Заявки» выше.
                              // isGuest
                              //     ? const GuestAccessPage(
                              //         showBackButton: false,
                              //         title: 'Мои заявки',
                              //         message: 'Войдите, чтобы просматривать и создавать заявки.',
                              //       )
                              //     : const MyApplicationsTab(),

                              isGuest
                                  ? const GuestAccessPage(
                                      showBackButton: false,
                                      title: 'Уведомления',
                                      message: 'Войдите, чтобы просматривать уведомления.',
                                    )
                                  : const NotificationsTab(),
                              isGuest
                                  ? const GuestAccessPage(
                                      showBackButton: false,
                                      title: 'Профиль',
                                      message: 'Войдите или зарегистрируйтесь, чтобы открыть профиль.',
                                    )
                                  : const ProfileNavBarPage(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
        ),
    );
  }

  static Widget _iconWithCount(IconData icon, int count) => Stack(
    clipBehavior: Clip.none,
    children: [
      Icon(icon),
      if (count > 0)
        Positioned(top: -8, right: -10, child: _CountBadge(count: count)),
    ],
  );
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
    decoration: BoxDecoration(
      color: const Color(0xFFE53935),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.white, width: 1.5),
    ),
    alignment: Alignment.center,
    child: Text(
      count > 99 ? '99+' : '$count',
      style: const TextStyle(
        color: Colors.white,
        fontSize: 10,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

/// Живое обновление заявок и уведомлений через Pusher.
///
/// Подписка после входа, отписка при выходе/госте. По сигналу:
/// счётчики профиля перечитываются всегда, список заявок — если он
/// показан, чат — если открыта именно эта заявка и сообщение не своё,
/// список уведомлений перечитывается тихо.
class _RealtimeConnector extends StatefulWidget {
  const _RealtimeConnector({required this.child});

  final Widget child;

  @override
  State<_RealtimeConnector> createState() => _RealtimeConnectorState();
}

class _RealtimeConnectorState extends State<_RealtimeConnector> {
  StreamSubscription<RealtimeSignal>? _subscription;
  StreamSubscription<Map<String, dynamic>>? _pushSubscription;

  @override
  void initState() {
    super.initState();
    _subscription = PusherRealtimeService.instance.signals.listen(_onSignal);
    _pushSubscription = PushNotificationService.instance.foregroundMessages
        .listen(_onForegroundPush);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncAuth(context.read<SmsAuthBloc>().state);
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _pushSubscription?.cancel();
    super.dispose();
  }

  void _syncAuth(SmsAuthState state) {
    final userId = state.maybeWhen(
      authenticated: (user) => user.id,
      orElse: () => null,
    );
    if (userId == null) {
      // Гость/выход/истёкшая сессия: чужие каналы не держим.
      // loading/codeSent посреди входа сюда тоже попадают, но подписки
      // в этот момент ещё нет, disconnect — безвредный no-op.
      final isSettledGuest = state.maybeWhen(
        guest: () => true,
        unauthenticated: () => true,
        orElse: () => false,
      );
      if (isSettledGuest) {
        PusherRealtimeService.instance.disconnect();
        context.read<ProfileCountersCubit>().reset();
      }
      return;
    }
    context.read<ProfileCountersCubit>().refresh();
    PusherRealtimeService.instance.connect(userId);
    // Блоки могли создаться гостевыми и не загрузиться: после входа
    // без пересоздания навигации подгружаем списки здесь.
    final ordersBloc = context.read<OrdersBloc>();
    if (ordersBloc.state.maybeWhen(initial: () => true, orElse: () => false)) {
      ordersBloc.add(const OrdersEvent.loadOrders());
    }
    final notificationsBloc = context.read<NotificationsBloc>();
    if (notificationsBloc.state.maybeWhen(
      initial: () => true,
      orElse: () => false,
    )) {
      notificationsBloc.add(const NotificationsEvent.load());
    }
  }

  /// Push в открытом приложении — тот же сигнал, что Pusher: счётчики
  /// перечитываем всегда, списки — тихо по типу пуша.
  void _onForegroundPush(Map<String, dynamic> data) {
    if (!mounted) return;
    context.read<ProfileCountersCubit>().refresh();
    switch (data['type']?.toString()) {
      case 'ticket':
        final ticketId = int.tryParse(data['ticket_id']?.toString() ?? '');
        final ordersBloc = context.read<OrdersBloc>();
        final openTicketId = ordersBloc.state.maybeWhen(
          orderReady: (order) => order.id,
          orElse: () => null,
        );
        if (openTicketId != null && openTicketId == ticketId) {
          ordersBloc.add(OrdersEvent.refreshOrder(openTicketId));
        } else if (openTicketId == null) {
          ordersBloc.add(const OrdersEvent.refreshOrders());
        }
      case 'notification':
        context.read<NotificationsBloc>().add(
          const NotificationsEvent.silentRefresh(),
        );
      default:
        context.read<NotificationsBloc>().add(
          const NotificationsEvent.silentRefresh(),
        );
    }
  }

  void _onSignal(RealtimeSignal signal) {
    if (!mounted) return;
    final counters = context.read<ProfileCountersCubit>();
    final ordersBloc = context.read<OrdersBloc>();
    final notificationsBloc = context.read<NotificationsBloc>();
    switch (signal) {
      case TicketActivitySignal(:final ticketId, :final activity, :final authorType):
        counters.refresh();
        final openTicketId = ordersBloc.state.maybeWhen(
          orderReady: (order) => order.id,
          orElse: () => null,
        );
        if (openTicketId != null && openTicketId == ticketId) {
          // Своё сообщение чат перечитает сам после отправки,
          // удалённую заявку перечитывать некуда.
          if (authorType != 'USER' && activity != 'deleted') {
            ordersBloc.add(OrdersEvent.refreshOrder(openTicketId));
          }
        } else if (openTicketId == null) {
          // Список показан (или будет показан): тихое обновление
          // сработает только поверх ready, в остальных состояниях
          // bloc его пропустит, а счётчик уже обновлён выше.
          ordersBloc.add(const OrdersEvent.refreshOrders());
        }
      case NotificationReceivedSignal():
        counters.refresh();
        notificationsBloc.add(const NotificationsEvent.silentRefresh());
      case RealtimeReconnectedSignal():
        counters.refresh();
        final openTicketId = ordersBloc.state.maybeWhen(
          orderReady: (order) => order.id,
          orElse: () => null,
        );
        if (openTicketId != null) {
          ordersBloc.add(OrdersEvent.refreshOrder(openTicketId));
        } else {
          ordersBloc.add(const OrdersEvent.refreshOrders());
        }
        notificationsBloc.add(const NotificationsEvent.silentRefresh());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<SmsAuthBloc, SmsAuthState>(
          listenWhen: (previous, current) {
            int? userIdOf(SmsAuthState state) => state.maybeWhen(
              authenticated: (user) => user.id,
              orElse: () => null,
            );
            bool isSettledGuest(SmsAuthState state) => state.maybeWhen(
              guest: () => true,
              unauthenticated: () => true,
              orElse: () => false,
            );
            return userIdOf(previous) != userIdOf(current) ||
                isSettledGuest(previous) != isSettledGuest(current);
          },
          listener: (context, state) => _syncAuth(state),
        ),
        // Открытие чата помечает ответы админа прочитанными, открытие
        // уведомления — его прочитанным: цифра в меню должна упасть
        // без перезахода, поэтому после таких состояний перечитываем
        // счётчики с сервера.
        BlocListener<OrdersBloc, OrdersState>(
          listenWhen: (previous, current) => current.maybeWhen(
            orderReady: (_) => true,
            orElse: () => false,
          ),
          listener: (context, state) =>
              context.read<ProfileCountersCubit>().refresh(),
        ),
        BlocListener<NotificationsBloc, NotificationsState>(
          listenWhen: (previous, current) {
            int unreadOf(NotificationsState state) => state.maybeWhen(
              ready: (page, _, _, _, _) => page.unreadCount,
              orElse: () => -1,
            );
            return unreadOf(previous) != unreadOf(current) &&
                unreadOf(current) >= 0;
          },
          listener: (context, state) =>
              context.read<ProfileCountersCubit>().refresh(),
        ),
      ],
      child: widget.child,
    );
  }
}
