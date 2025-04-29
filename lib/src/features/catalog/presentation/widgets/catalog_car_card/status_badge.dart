part of 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_car_card/catalog_car_card.dart';

class _StatusBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;

  const _StatusBadge({
    required this.text,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(text,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: const Color.fromRGBO(255, 255, 255, 1),
              )),
    );
  }
}
