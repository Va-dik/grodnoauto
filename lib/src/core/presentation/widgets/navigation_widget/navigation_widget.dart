import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/bloc/navigation_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/pages/catalog_page.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_filter/catalog_filter.dart';
import 'package:grodno_sto/src/features/main/presentation/pages/main_page.dart';
import 'package:grodno_sto/src/features/orders/presentation/pages/orders_page.dart';
import 'package:grodno_sto/src/features/profile_nav_bar/presentation/pages/profile_nav_bar_page.dart';
import 'package:grodno_sto/src/features/promotions/presentation/pages/promotions_page.dart';
import 'package:iconsax/iconsax.dart';

class NavigationWidget extends StatelessWidget {
  const NavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NavigationBloc>(
      create: (context) =>
          NavigationBloc()..add(const NavigationEvent.changePage(pageIndex: 0)),
      child: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) => state.when(
          // Начальное состояние (инициализация блока)
          initial: () => const SizedBox(),
          // Состояние, при котором данные загружены
          ready: (navigation) => Scaffold(
            appBar: navigation.currentPage != 0 && navigation.currentPage != 4
                ? AppBar(
                    actions: navigation.currentPage == 1
                        ? [
                            IconButton(
                                onPressed: () => showModalBottomSheet(
                                      isScrollControlled: true,
                                      context: context,
                                      builder: (context) => CatalogFilter(),
                                    ),
                                icon: const Icon(Icons.tune))
                          ]
                        : null,
                    title: Text(
                      navigation.currentPage == 1
                          ? 'Каталог'
                          : navigation.currentPage == 2
                              ? 'Мои заявки'
                              : 'Акции',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  )
                : null,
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
              child: IndexedStack(
                index: navigation.currentPage,
                children: const [
                  MainPage(),
                  CatalogPage(),
                  OrdersPage(),
                  PromotionsPage(),
                  ProfileNavBarPage(points: 34),
                ],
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
                        builder: (context) => const FlutterLogo(),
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
                        builder: (context) => const FlutterLogo(),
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
