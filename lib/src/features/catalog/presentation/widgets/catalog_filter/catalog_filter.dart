import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';
import 'package:grodno_sto/src/features/catalog/presentation/bloc/catalog_bloc.dart';

class CatalogFilter extends StatelessWidget {
  const CatalogFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.88,
      maxChildSize: 0.95,
      minChildSize: 0.55,
      builder: (context, scrollController) => ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: Material(
          color: Colors.white,
          child: BlocBuilder<CatalogBloc, CatalogState>(
            builder: (context, state) => state.when(
              initial: () => const _FilterLoading(),
              loading: () => const _FilterLoading(),
              error: (message) => _FilterError(message: message),
              ready: (page, _, __) => _CatalogFilterForm(
                key: ValueKey(context.read<CatalogBloc>().filterSelection),
                options: page.filterOptions ?? const CatalogFilterOptions(),
                initialSelection: context.read<CatalogBloc>().filterSelection,
                scrollController: scrollController,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CatalogFilterForm extends StatefulWidget {
  const _CatalogFilterForm({
    super.key,
    required this.options,
    required this.initialSelection,
    required this.scrollController,
  });

  final CatalogFilterOptions options;
  final CatalogFilterSelection initialSelection;
  final ScrollController scrollController;

  @override
  State<_CatalogFilterForm> createState() => _CatalogFilterFormState();
}

class _CatalogFilterFormState extends State<_CatalogFilterForm> {
  late final TextEditingController _minPriceController;
  late final TextEditingController _maxPriceController;
  late Set<int> _brandIds;
  late Set<int> _shopIds;
  late Set<int> _metkaIds;
  late Map<String, Set<int>> _attributeVariantIds;
  late String? _sort;
  bool _showAllParameters = false;

  @override
  void initState() {
    super.initState();
    _minPriceController = TextEditingController(
      text: _priceText(widget.initialSelection.minPrice),
    );
    _maxPriceController = TextEditingController(
      text: _priceText(widget.initialSelection.maxPrice),
    );
    _brandIds = widget.initialSelection.brandIds.toSet();
    _shopIds = widget.initialSelection.shopIds.toSet();
    _metkaIds = widget.initialSelection.metkaIds.toSet();
    _attributeVariantIds = widget.initialSelection.attributeVariantIds.map(
      (key, value) => MapEntry(key, value.toSet()),
    );
    _sort = widget.initialSelection.sort;
  }

  @override
  void dispose() {
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const fieldSpacing = SizedBox(height: 12);

    return Column(
      children: [
        Expanded(
          child: ListView(
            controller: widget.scrollController,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            children: [
              const _DragHandle(),
              const SizedBox(height: 12),
              Text(
                'Фильтр',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 24),
              CatalogMultiSelectField(
                title: 'Марка',
                options: widget.options.brands,
                selectedIds: _brandIds,
                onChanged: (ids) => setState(() => _brandIds = ids),
              ),
              fieldSpacing,
              CatalogMultiSelectField(
                title: 'Магазин',
                options: widget.options.shops,
                selectedIds: _shopIds,
                onChanged: (ids) => setState(() => _shopIds = ids),
              ),
              fieldSpacing,
              CatalogMultiSelectField(
                title: 'Метка',
                options: widget.options.metkas,
                selectedIds: _metkaIds,
                // Метки — чипсами в ряд с переносом, не столбиком.
                useChips: true,
                onChanged: (ids) => setState(() => _metkaIds = ids),
              ),
              fieldSpacing,
              Row(
                children: [
                  Expanded(
                    child: _PriceField(
                      controller: _minPriceController,
                      label: 'Цена от, BYN',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _PriceField(
                      controller: _maxPriceController,
                      label: 'Цена до, BYN',
                    ),
                  ),
                ],
              ),
              fieldSpacing,
              _SortField(
                value: _sort,
                onChanged: (value) => setState(() => _sort = value),
              ),
              if (widget.options.attributes.isNotEmpty) ...[
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: () =>
                      setState(() => _showAllParameters = !_showAllParameters),
                  icon: Icon(
                    _showAllParameters ? Icons.expand_less : Icons.tune,
                  ),
                  label: Text(
                    _showAllParameters
                        ? 'Скрыть характеристики'
                        : 'Характеристики (${widget.options.attributes.length})',
                  ),
                ),
              ],
              if (_showAllParameters)
                for (final attribute in widget.options.attributes) ...[
                  fieldSpacing,
                  CatalogMultiSelectField(
                    title: attribute.name,
                    options: attribute.variants,
                    selectedIds:
                        _attributeVariantIds[attribute.slug] ?? const {},
                    onChanged: (ids) => setState(() {
                      if (ids.isEmpty) {
                        _attributeVariantIds.remove(attribute.slug);
                      } else {
                        _attributeVariantIds[attribute.slug] = ids;
                      }
                    }),
                  ),
                ],
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PrimaryButton(
                  text: 'Показать автомобили',
                  onPressed: _applyFilters,
                ),
                ResetLink(onReset: _resetFilters),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _priceText(double? price) => price == null
      ? ''
      : price == price.roundToDouble()
      ? price.toStringAsFixed(0)
      : price.toString();

  double? _parsePrice(String value) =>
      value.trim().isEmpty ? null : double.tryParse(value.replaceAll(',', '.'));

  void _applyFilters() {
    final minPrice = _parsePrice(_minPriceController.text);
    final maxPrice = _parsePrice(_maxPriceController.text);
    if ((_minPriceController.text.trim().isNotEmpty && minPrice == null) ||
        (_maxPriceController.text.trim().isNotEmpty && maxPrice == null)) {
      _showValidationError('Введите корректную цену.');
      return;
    }
    if (minPrice != null && maxPrice != null && minPrice > maxPrice) {
      _showValidationError('Цена «от» не может быть выше цены «до».');
      return;
    }

    final selection = CatalogFilterSelection(
      brandIds: _brandIds.toList(),
      shopIds: _shopIds.toList(),
      metkaIds: _metkaIds.toList(),
      attributeVariantIds: {
        for (final entry in _attributeVariantIds.entries)
          if (entry.value.isNotEmpty) entry.key: entry.value.toList(),
      },
      minPrice: minPrice,
      maxPrice: maxPrice,
      sort: _sort,
    );
    context.read<CatalogBloc>().add(CatalogEvent.applyFilters(selection));
    Navigator.pop(context);
  }

  void _resetFilters() {
    _minPriceController.clear();
    _maxPriceController.clear();
    final catalogBloc = context.read<CatalogBloc>();
    catalogBloc.add(
      CatalogEvent.applyFilters(
        CatalogFilterSelection(
          brandIds: [if (catalogBloc.brandId case final brandId?) brandId],
        ),
      ),
    );
    Navigator.pop(context);
  }

  void _showValidationError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(AppSnackBar.warning(message));
  }
}

class CatalogMultiSelectField extends StatelessWidget {
  const CatalogMultiSelectField({
    super.key,
    required this.title,
    required this.options,
    required this.selectedIds,
    required this.onChanged,
    this.useChips = false,
  });

  final String title;
  final List<CatalogFilterOption> options;
  final Set<int> selectedIds;
  final ValueChanged<Set<int>> onChanged;

  /// Варианты чипсами в ряд с переносом (метки) вместо списка столбиком.
  final bool useChips;

  @override
  Widget build(BuildContext context) {
    final selectedNames = options
        .where((option) => selectedIds.contains(option.id))
        .map((option) => option.name)
        .toList();
    final summary = selectedNames.isEmpty
        ? 'Любые'
        : selectedNames.length <= 2
        ? selectedNames.join(', ')
        : 'Выбрано: ${selectedNames.length}';

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: options.isEmpty ? null : () => _showOptions(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: title,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          suffixIcon: selectedIds.isEmpty
              ? const Icon(Icons.keyboard_arrow_down)
              : IconButton(
                  tooltip: 'Очистить',
                  onPressed: () => onChanged({}),
                  icon: const Icon(Icons.close, size: 20),
                ),
        ),
        child: Text(
          options.isEmpty ? 'Нет доступных значений' : summary,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(color: options.isEmpty ? Colors.grey : null),
        ),
      ),
    );
  }

  Future<void> _showOptions(BuildContext context) async {
    final selected = await showDialog<Set<int>>(
      context: context,
      builder: (_) => _MultiSelectDialog(
        title: title,
        options: options,
        initialSelectedIds: selectedIds,
        useChips: useChips,
      ),
    );
    if (selected != null) onChanged(selected);
  }
}

class _MultiSelectDialog extends StatefulWidget {
  const _MultiSelectDialog({
    required this.title,
    required this.options,
    required this.initialSelectedIds,
    this.useChips = false,
  });

  final String title;
  final List<CatalogFilterOption> options;
  final Set<int> initialSelectedIds;
  final bool useChips;

  @override
  State<_MultiSelectDialog> createState() => _MultiSelectDialogState();
}

class _MultiSelectDialogState extends State<_MultiSelectDialog> {
  late final Set<int> _selectedIds = {...widget.initialSelectedIds};
  final TextEditingController _searchController = TextEditingController();
  String _searchText = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final options = widget.options
        .where(
          (option) => option.name.toLowerCase().contains(
            _searchText.toLowerCase().trim(),
          ),
        )
        .toList();

    return AlertDialog(
      constraints: const BoxConstraints(maxWidth: AdaptiveLayout.dialogMaxWidth),
      title: Text(widget.title),
      content: SizedBox(
        width: double.maxFinite,
        height: MediaQuery.sizeOf(context).height * 0.55,
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Поиск',
              ),
              onChanged: (value) => setState(() => _searchText = value),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: widget.useChips
                  ? SingleChildScrollView(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final option in options)
                            FilterChip(
                              label: Text(option.name),
                              selected: _selectedIds.contains(option.id),
                              showCheckmark: false,
                              selectedColor: Colors.black,
                              labelStyle: TextStyle(
                                color: _selectedIds.contains(option.id)
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              onSelected: (selected) => setState(() {
                                if (selected) {
                                  _selectedIds.add(option.id);
                                } else {
                                  _selectedIds.remove(option.id);
                                }
                              }),
                            ),
                        ],
                      ),
                    )
                  : ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  return CheckboxListTile(
                    value: _selectedIds.contains(option.id),
                    title: Text(option.name),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (selected) => setState(() {
                      if (selected == true) {
                        _selectedIds.add(option.id);
                      } else {
                        _selectedIds.remove(option.id);
                      }
                    }),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: DialogActionButtonStyle.secondaryText.copyWith(
            minimumSize: const WidgetStatePropertyAll(Size(120, 52)),
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
            textStyle: const WidgetStatePropertyAll(
              TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          child: const Text('Отмена'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _selectedIds),
          style: DialogActionButtonStyle.primaryFilled.copyWith(
            minimumSize: const WidgetStatePropertyAll(Size(120, 52)),
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
            textStyle: const WidgetStatePropertyAll(
              TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          child: const Text('Готово'),
        ),
      ],
    );
  }
}

class _PriceField extends StatelessWidget {
  const _PriceField({required this.controller, required this.label});

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9,.]'))],
      decoration: InputDecoration(
        labelText: label,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class _SortField extends StatelessWidget {
  const _SortField({required this.value, required this.onChanged});

  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value ?? '',
      decoration: InputDecoration(
        labelText: 'Сортировка',
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      items: const [
        DropdownMenuItem(value: '', child: Text('По умолчанию')),
        DropdownMenuItem(value: 'price-asc', child: Text('Сначала дешевле')),
        DropdownMenuItem(value: 'price-desc', child: Text('Сначала дороже')),
      ],
      onChanged: (nextValue) =>
          onChanged(nextValue == null || nextValue.isEmpty ? null : nextValue),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.text, required this.onPressed});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          backgroundColor: const Color(0xFF386BFF),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        icon: const Icon(Icons.tune, color: Colors.white),
        label: Text(
          text,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
        ),
      ),
    );
  }
}

class ResetLink extends StatelessWidget {
  const ResetLink({super.key, required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton.icon(
        onPressed: onReset,
        icon: const Icon(Icons.close, color: Colors.grey),
        label: Text(
          'Сбросить фильтр',
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(fontWeight: FontWeight.w500, color: Colors.grey),
        ),
      ),
    );
  }
}

class _FilterLoading extends StatelessWidget {
  const _FilterLoading();

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: CircularProgressIndicator(),
    ),
  );
}

class _FilterError extends StatelessWidget {
  const _FilterError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => context.read<CatalogBloc>().add(
              const CatalogEvent.loadCatalog(),
            ),
            icon: const Icon(Icons.refresh),
            label: const Text('Повторить'),
          ),
        ],
      ),
    ),
  );
}

class _DragHandle extends StatelessWidget {
  const _DragHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 44,
        height: 4,
        margin: const EdgeInsets.only(top: 4),
        decoration: BoxDecoration(
          color: const Color(0x26000000),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
