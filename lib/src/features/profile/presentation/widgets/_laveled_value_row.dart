part of '../pages/profile_page.dart';

class _LabeledValueRow extends StatelessWidget {
  const _LabeledValueRow({
    required this.label,
    this.value,
    this.action,
    required this.textTheme,
  });

  final String label;
  final String? value;
  final Widget? action;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final valueWidget = value == null
        ? null
        : Expanded(child: Text(value!, style: textTheme.titleSmall));
    return Row(
      children: [
        SizedBox(width: 100, child: Text(label, style: textTheme.titleSmall)),
        const SizedBox(width: 8),
        ?valueWidget,
        ?action,
      ],
    );
  }
}
