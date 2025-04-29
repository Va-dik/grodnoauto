import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileNavBarButton extends StatelessWidget {
  const ProfileNavBarButton(
      {super.key, required this.name, required this.onPressed});
  final String name;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.all(0),
      onPressed: onPressed,
      child: Text(
        name,
        style: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
