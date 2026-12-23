import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_filter/catalog_filter.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';

class CatalogAppBar extends StatefulWidget implements PreferredSizeWidget {
  const CatalogAppBar({super.key, required this.title});

  final String title;

  @override
  // На планшете апп-бар выше, как CustomAppBar: сверху нужен воздух.
  Size get preferredSize {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final isTablet =
        view.physicalSize.width / view.devicePixelRatio >= 600;
    return Size.fromHeight(isTablet ? 50 : kToolbarHeight); 
  } 

  @override
  State<CatalogAppBar> createState() => _CatalogAppBarState();
}

class _CatalogAppBarState extends State<CatalogAppBar> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  Timer? _searchDebounce;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<CatalogBloc>().searchQuery,
    );
    _searchFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalogBloc = context.read<CatalogBloc>();
    return AppBar(
      toolbarHeight:
          MediaQuery.sizeOf(context).width >= 600 ? 50 : null, 
      title: _isSearching 
          ? TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              autofocus: true,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Марка или модель',
                border: InputBorder.none,
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Очистить поиск',
                        onPressed: () {
                          _searchController.clear();
                          _search('');
                          setState(() {});
                          _searchFocusNode.requestFocus();
                        },
                        icon: const Icon(Icons.close),
                      ),
              ),
              onChanged: _scheduleSearch,
              onSubmitted: _search,
            )
          : Text(
              widget.title,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
      actions: [
        if (_isSearching)
          IconButton(
            tooltip: 'Закрыть поиск',
            onPressed: () {
              _searchDebounce?.cancel();
              _searchController.clear();
              _search('');
              _searchFocusNode.unfocus();
              setState(() => _isSearching = false);
            },
            icon: const Icon(Icons.close),
          )
        else
          IconButton(
            tooltip: 'Поиск',
            onPressed: () {
              setState(() => _isSearching = true);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) _searchFocusNode.requestFocus();
              });
            },
            icon: const Icon(Icons.search),
          ),
        IconButton(
          tooltip: 'Фильтр',
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (_) => BlocProvider.value(
              value: catalogBloc,
              child: const CatalogFilter(),
            ),
          ),
          icon: const Icon(Icons.tune),
        ),
        const SiteSettingsCallButton(kind: SitePhoneKind.main, iconOnly: true),
      ],
    );
  }

  void _scheduleSearch(String query) {
    setState(() {});
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 350),
      () => _search(query),
    );
  }

  void _search(String query) {
    _searchDebounce?.cancel();
    context.read<CatalogBloc>().add(CatalogEvent.search(query));
  }
}
