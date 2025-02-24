import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/bloc/navigation_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/pages/catalog_page.dart';
import 'package:grodno_sto/src/features/main/presentation/pages/main_page.dart';
import 'package:grodno_sto/src/features/orders/presentation/pages/orders_page.dart';
import 'package:grodno_sto/src/features/profile/presentation/pages/profile_page.dart';
import 'package:grodno_sto/src/features/promotions/presentation/pages/promotions_page.dart';
import 'package:grodno_sto/src/features/select_service_station/presentation/pages/select_service_station_page.dart';
import 'package:grodno_sto/src/features/service_request/presentation/pages/service_request_page.dart';

class NavigationWidget extends StatelessWidget {
  const NavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocProvider<NavigationBloc>(
      create: (context) =>
          NavigationBloc()..add(const NavigationEvent.changePage(pageIndex: 0)),
      child: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) => state.when(
          // Начальное состояние (инициализация блока)
          initial: () => const SizedBox(),
          // Состояние, при котором данные загружены
          ready: (navigation) => Scaffold(
            bottomNavigationBar: BottomBar(
              onTap: (value) => context
                  .read<NavigationBloc>()
                  .add(NavigationEvent.changePage(pageIndex: value)),
              selectedIndex: navigation.currentPage,
              items: const [
                BottomBarItem(
                  icon: Icon(Icons.home),
                  title: Text('Главная'),
                  activeColor: Colors.black,
                  backgroundColorOpacity: 1,
                  activeIconColor: Colors.white,
                  activeTitleColor: Colors.white,
                ),
                BottomBarItem(
                  icon: Icon(Icons.list),
                  title: Text('Каталог'),
                  activeColor: Colors.black,
                  backgroundColorOpacity: 1,
                  activeIconColor: Colors.white,
                  activeTitleColor: Colors.white,
                ),
                BottomBarItem(
                  icon: Icon(Icons.shopping_cart_outlined),
                  title: Text('Заказы'),
                  activeColor: Colors.black,
                  backgroundColorOpacity: 1,
                  activeIconColor: Colors.white,
                  activeTitleColor: Colors.white,
                ),
                BottomBarItem(
                  icon: Icon(Icons.percent),
                  title: Text('Акции'),
                  activeColor: Colors.black,
                  backgroundColorOpacity: 1,
                  activeIconColor: Colors.white,
                  activeTitleColor: Colors.white,
                ),
                BottomBarItem(
                  icon: Icon(Icons.person),
                  title: Text('Профиль'),
                  activeColor: Colors.black,
                  backgroundColorOpacity: 1,
                  activeIconColor: Colors.white,
                  activeTitleColor: Colors.white,
                ),
              ],
            ),
            body: SafeArea(
              child: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  if (navigation.currentPage != 4) {
                    return [
                      SliverAppBar(
                        expandedHeight: screenHeight * 0.24,
                        floating: false,
                        centerTitle: true,
                        flexibleSpace: const FlexibleSpaceBar(
                          background: AppLogo(),
                        ),
                      ),
                    ];
                  } else {
                    return [];
                  }
                },
                body: IndexedStack(
                  index: navigation.currentPage,
                  children: const [
                    MainPage(),
                    CatalogPage(),
                    OrdersPage(),
                    PromotionsPage(),
                    ProfilePage(points: 34),
                  ],
                ),
              ),
            ),
            floatingActionButton: ExpandableFab(
              closeButtonBuilder: FloatingActionButtonBuilder(
                size: 70,
                builder: (context, onPressed, progress) => FloatingActionButton(
                  heroTag: null,
                  backgroundColor: Colors.black,
                  onPressed: onPressed,
                  child: const Icon(Icons.menu, color: Colors.white),
                ),
              ),
              openButtonBuilder: FloatingActionButtonBuilder(
                size: 70,
                builder: (context, onPressed, progress) => FloatingActionButton(
                  heroTag: null,
                  backgroundColor: Colors.black,
                  onPressed: onPressed,
                  child: const Icon(Icons.menu, color: Colors.white),
                ),
              ),
              distance: 70,
              type: ExpandableFabType.fan,
              children: [
                FloatingActionButton.small(
                  heroTag: null,
                  backgroundColor: Colors.white,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SelectServiceStationPage(),
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.garage_rounded,
                    size: 30,
                    color: Colors.black,
                  ),
                ),
                FloatingActionButton.small(
                  heroTag: null,
                  backgroundColor: Colors.white,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ServiceRequestPage(),
                      ),
                    );
                  },
                  child: const Icon(Icons.call, size: 30, color: Colors.black),
                ),
              ],
            ),
            floatingActionButtonLocation: ExpandableFab.location,
          ),
        ),
      ),
    );
  }
}
