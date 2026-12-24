import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/core/data/models/message_dialog_model/message_dialog_model.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key, required this.messageDialogModel});

  final MessageDialogModel messageDialogModel;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      constraints: const BoxConstraints(maxWidth: AdaptiveLayout.dialogMaxWidth),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: DialogActionButtonStyle.primaryElevated,
            onPressed: () {
              Navigator.pop(context);
              // if (messageDialogModel.onPressed != null) {
              //   messageDialogModel.onPressed!();
              // }
            },
            child: const Text('Ок'),
          ),
        )
      ],
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              messageDialogModel.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              messageDialogModel.description,
              style: Theme.of(context).textTheme.bodySmall,
            )
          ],
        ),
      ),
    );
  }
}
