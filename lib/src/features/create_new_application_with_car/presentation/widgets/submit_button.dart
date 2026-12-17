import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required this.onPressed,
    this.isSubmitting = false,
    this.backgroundColor = Colors.black,
  });

  final VoidCallback? onPressed;
  final bool isSubmitting;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isSubmitting ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: isSubmitting
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                'Отправить на оценку',
                style: Theme.of(context).textTheme.titleLarge!
                    .copyWith(fontWeight: FontWeight.w700, color: Colors.white),
              ),
      ),
    );
  }
}
