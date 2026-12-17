import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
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
import 'package:grodno_sto/src/features/my_applications/presentation/pages/my_applications_page.dart';
import 'package:grodno_sto/src/features/notifications/data/datasources/remote/notification_remote_data_source.dart';
import 'package:grodno_sto/src/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:grodno_sto/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:grodno_sto/src/features/notifications/presentation/pages/notifications_page.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:grodno_sto/src/features/profile_nav_bar/presentation/pages/profile_nav_bar_page.dart';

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
              final isGuest = authState.maybeWhen(
                guest: () => true,
                unauthenticated: () => true,
                registration: () => true,
                loading: () => true,
                orElse: () => false,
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
                                return BottomBar(
                                  onTap: (value) =>
                                      context.read<NavigationBloc>().add(
                                        NavigationEvent.changePage(
                                          pageIndex: value,
                                        ),
                                      ),
                                  selectedIndex: navigation.currentPage,
                                  itemPadding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 4,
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
                                    const BottomBarItem(
                                      icon: Icon(Icons.assignment_outlined),
                                      title: Text('Заявки'),
                                      activeColor: Colors.black,
                                      backgroundColorOpacity: 1,
                                      activeIconColor: Colors.white,
                                      activeTitleColor: Colors.white,
                                    ),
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
                                );
                              },
                            ),
                        body: SafeArea(
                          child: IndexedStack(
                            index: navigation.currentPage,
                            children: [
                              const MainPage(),
                              const CatalogTab(),
                              isGuest
                                  ? const GuestAccessPage(
                                      showBackButton: false,
                                      title: 'Мои заявки',
                                      message: 'Войдите, чтобы просматривать и создавать заявки.',
                                    )
                                  : const MyApplicationsTab(),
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
                                  : const ProfileNavBarPage(points: 34),
                            ],
                          ),
                        ),
                        // floatingActionButton: ExpandableFab(
                        //   closeButtonBuilder: FloatingActionButtonBuilder(
                        //     size: 70,
                        //     builder: (context, onPressed, progress) =>
                        //         FloatingActionButton(
                        //           heroTag: null,
                        //           backgroundColor: Colors.black,
                        //           onPressed: onPressed,
                        //           child: const Icon(Icons.menu, color: Colors.white),
                        //         ),
                        //   ),
                        //   openButtonBuilder: FloatingActionButtonBuilder(
                        //     size: 70,
                        //     builder: (context, onPressed, progress) =>
                        //         FloatingActionButton(
                        //           heroTag: null,
                        //           backgroundColor: Colors.black,
                        //           onPressed: onPressed,
                        //           child: const Icon(Icons.menu, color: Colors.white),
                        //         ),
                        //   ),
                        //   distance: 70,
                        //   type: ExpandableFabType.fan,
                        //   children: [
                        //     FloatingActionButton.small(
                        //       heroTag: null,
                        //       backgroundColor: Colors.white,
                        //       onPressed: () {
                        //         Navigator.push(
                        //           context,
                        //           MaterialPageRoute(
                        //             builder: (context) => const FlutterLogo(),
                        //           ),
                        //         );
                        //       },
                        //       child: const Icon(
                        //         Icons.garage_rounded,
                        //         size: 30,
                        //         color: Colors.black,
                        //       ),
                        //     ),
                        //     FloatingActionButton.small(
                        //       heroTag: null,
                        //       backgroundColor: Colors.white,
                        //       onPressed: () {
                        //         Navigator.push(
                        //           context,
                        //           MaterialPageRoute(
                        //             builder: (context) => const FlutterLogo(),
                        //           ),
                        //         );
                        //       },
                        //       child: const Icon(
                        //         Icons.call,
                        //         size: 30,
                        //         color: Colors.black,
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // floatingActionButtonLocation:
                        //     FloatingActionButtonLocation.endFloat,
                      ),
                    ),
                  ),
                ),
              );
            },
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
