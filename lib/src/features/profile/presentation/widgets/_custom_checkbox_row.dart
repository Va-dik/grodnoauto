part of '../pages/profile_page.dart';

class _CustomCheckboxRow extends StatelessWidget {
  const _CustomCheckboxRow({
    required this.value,
    required this.onChanged,
    required this.text,
    this.highlightedText,
    this.remainingText,
    required this.textTheme,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;
  final String text;
  final String? highlightedText;
  final String? remainingText;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.black,
            checkColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: textTheme.titleSmall,
                children: [
                  TextSpan(text: text),
                  TextSpan(
                    text: highlightedText,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(text: remainingText),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
