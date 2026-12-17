import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';

class CatalogDetailsPage extends StatelessWidget {
  const CatalogDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: null),
      body: SafeArea(child: _Body()),
      bottomNavigationBar: _BottomActions(),
    );
  }
}

/// --------------------- BODY ---------------------
class _Body extends StatefulWidget {
  const _Body();

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  final _images = [
    'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
    'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
    'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
    'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
      children: [
        const SizedBox(height: 16),
        _ImageCarousel(images: _images),
        const SizedBox(height: 8),
        const SizedBox(height: 24),
        _TitleAndPrice(),
        const SizedBox(height: 16),
        const _SpecsGrid(),
        const SizedBox(height: 24),
        const _CharacteristicsTile(),
        const SizedBox(height: 16),
        const _TestDriveBanner(),
      ],
    );
  }
}

/// --------------------- IMAGE CAROUSEL ---------------------
class _ImageCarousel extends StatelessWidget {
  const _ImageCarousel({required this.images, super.key});
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            PhotoCarouselWidget(images: images),
            // бейджи
            const Positioned(
              top: 12,
              left: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StockBadge(text: 'в наличии', color: Color(0xFF20B36C)),
                  SizedBox(height: 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StockBadge extends StatelessWidget {
  const _StockBadge({required this.text, required this.color});
  final String text;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

/// ---------------------  TITLE + PRICE ---------------------
class _TitleAndPrice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text.rich(
            TextSpan(
              text: 'HAVAL F7 ',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
              children: [
                TextSpan(
                  text: 'ELITE',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Text(
          '82 610 руб.',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

/// --------------------- SPEC GRID ---------------------
class _SpecsGrid extends StatelessWidget {
  const _SpecsGrid();

  @override
  Widget build(BuildContext context) {
    const itemStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w500);
    final specs = ['1.5л., 150 л.с.', 'АКПП', 'Бензин', 'передний привод'];
    return Wrap(
      spacing: 24,
      runSpacing: 16,
      children: specs
          .map(
            (e) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rate_rounded, size: 20),
                const SizedBox(width: 4),
                Text(e, style: itemStyle),
              ],
            ),
          )
          .toList(),
    );
  }
}

/// ---------------------  ХАРАКТЕРИСТИКИ (свёрнутый блок) ---------------------
class _CharacteristicsTile extends StatelessWidget {
  const _CharacteristicsTile();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
      child: ExpansionTile(
        collapsedShape: const RoundedRectangleBorder(side: BorderSide.none),
        shape: const RoundedRectangleBorder(side: BorderSide.none),
        title: Text(
          'Характеристики',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        childrenPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        children: const [
          _CharacteristicRow('Кузов', 'Кроссовер'),
          _CharacteristicRow('Двигатель', '1.5 бензин'),
          _CharacteristicRow('Мощность', '150 л.с.'),
          _CharacteristicRow('Привод', 'Передний'),
          _CharacteristicRow('КПП', 'АКПП'),
          _CharacteristicRow('Разгон 0-100', '9.6 с'),
        ],
      ),
    );
  }
}

class _CharacteristicRow extends StatelessWidget {
  const _CharacteristicRow(this.title, this.value);
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

/// ---------------------  TEST-DRIVE BANNER ---------------------
class _TestDriveBanner extends StatelessWidget {
  const _TestDriveBanner();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: CupertinoButton(
        padding: const EdgeInsets.all(0),
        onPressed: () {},
        child: Image.asset('assets/images/test_drive_banner.png'),
      ),
    );
  }
}

/// ---------------------  BOTTOM ACTIONS ---------------------
class _BottomActions extends StatelessWidget {
  const _BottomActions();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {},
              child: const Text(
                'Зарезервировать',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Colors.black, width: 1),
              ),
              onPressed: () {},
              child: const Text(
                'Консультация',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------------------  STYLE HELPERS ---------------------
InputDecoration _fieldDecoration(String hint) => InputDecoration(
  hintText: hint,
  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
);
