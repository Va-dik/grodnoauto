import 'package:flutter/material.dart';

class ProblemDescriptionField extends StatelessWidget {
  const ProblemDescriptionField({
    super.key,
    required this.hintText,
    this.useBorder = true,
  });

  final String hintText;
  final bool useBorder;

  @override
  Widget build(BuildContext context) {
    return TextField(
      minLines: 4,
      maxLines: 6,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        fillColor: const Color(0xFFF4F4F4),
        filled: true,
        hintText: hintText,
        enabledBorder: useBorder
            ? const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              )
            : const OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.all(Radius.circular(8))),
        contentPadding: const EdgeInsets.all(12),
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
              color: const Color(0xFF989AAB),
            ),
      ),
    );
  }
}
