import 'package:flutter/material.dart';

class CatalogFilter extends StatefulWidget {
  const CatalogFilter({super.key});

  @override
  State<CatalogFilter> createState() => _CatalogFilterState();
}

class _CatalogFilterState extends State<CatalogFilter> {
  final _sheetController = DraggableScrollableController();
  bool _showAll = false;

  // ключи для сброса
  final _brandKeys = List.generate(3, (_) => GlobalKey<_BrandSelectorState>());
  final _priceKey = GlobalKey<_PriceFieldState>();

  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(28);

    return DraggableScrollableSheet(
      controller: _sheetController,
      expand: false,
      maxChildSize: 0.95,
      builder: (ctx, scrollController) {
        return ClipRRect(
          borderRadius:
              const BorderRadius.only(topLeft: radius, topRight: radius),
          child: Material(
            color: Colors.white,
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                const _DragHandle(),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    'Фильтр',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 24),
                for (int i = 0; i < 3; i++) ...[
                  BrandSelector(key: _brandKeys[i]),
                  const SizedBox(height: 12),
                ],
                PriceField(key: _priceKey),
                const SizedBox(height: 12),
                const PriceReducedTile(),
                const SizedBox(height: 12),
                if (_showAll) ...[
                  for (int i = 0; i < 10; i++) ...[
                    const _DummyField(),
                    const SizedBox(height: 12),
                  ],
                ],
                const SizedBox(height: 24),
                PrimaryButton(
                  text: 'Все параметры',
                  onPressed: _expandAndShowExtras,
                ),
                ResetLink(onReset: _resetAll),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _expandAndShowExtras() async {
    await _sheetController.animateTo(
      1.0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    setState(() => _showAll = true);
  }

  void _resetAll() {
    for (var key in _brandKeys) {
      key.currentState?.reset();
    }
    _priceKey.currentState?.reset();
    setState(() => _showAll = false);
  }
}

class BrandSelector extends StatefulWidget {
  const BrandSelector({super.key});

  @override
  State<BrandSelector> createState() => _BrandSelectorState();
}

class _BrandSelectorState extends State<BrandSelector> {
  static const _brands = ['HAVAL', 'BMW', 'Audi', 'Tesla'];
  String? _value;

  void reset() => setState(() => _value = null);

  @override
  Widget build(BuildContext context) {
    if (_value == null) {
      return DropdownButtonFormField<String>(
        value: _value,
        decoration: _fieldDecoration('Марка'),
        items: _brands
            .map(
                (e) => DropdownMenuItem(value: e, child: Text(e.toUpperCase())))
            .toList(),
        onChanged: (v) => setState(() => _value = v),
      );
    }
    return SelectedChip(label: _value!, onClear: reset);
  }
}

class PriceField extends StatefulWidget {
  const PriceField({super.key});

  @override
  State<PriceField> createState() => _PriceFieldState();
}

class _PriceFieldState extends State<PriceField> {
  final _controller = TextEditingController();

  void reset() => _controller.clear();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      keyboardType: TextInputType.number,
      decoration: _fieldDecoration('Цена, BYN'),
    );
  }
}

class SelectedChip extends StatelessWidget {
  const SelectedChip({super.key, required this.label, required this.onClear});

  final String label;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Text(label,
              style:
                  const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const Spacer(),
          GestureDetector(
            onTap: onClear,
            child: const Icon(Icons.close, size: 20),
          )
        ],
      ),
    );
  }
}

class PriceReducedTile extends StatefulWidget {
  const PriceReducedTile({super.key});

  @override
  State<PriceReducedTile> createState() => _PriceReducedTileState();
}

class _PriceReducedTileState extends State<PriceReducedTile> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          const Icon(Icons.local_fire_department_rounded,
              color: Colors.red, size: 20),
          const SizedBox(width: 8),
          const Expanded(
            child: Text('Цена снижена',
                style: TextStyle(fontWeight: FontWeight.w600)),
          ),
          Checkbox(
            value: _checked,
            onChanged: (v) => setState(() => _checked = v ?? false),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.text, required this.onPressed});
  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10),
        backgroundColor: const Color(0xFF386BFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed,
      icon: const Icon(Icons.tune),
      label: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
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
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontWeight: FontWeight.w400, color: Colors.grey),
        ),
      ),
    );
  }
}

/// Заглушка для дополнительных параметров
class _DummyField extends StatelessWidget {
  const _DummyField();

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: _fieldDecoration('Марка'),
    );
  }
}

/// Ручка‑индикатор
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
          color: Colors.black.withOpacity(.15),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

InputDecoration _fieldDecoration(String hint) => InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    );
