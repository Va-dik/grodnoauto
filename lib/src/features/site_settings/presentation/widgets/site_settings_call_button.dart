import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/features/site_settings/domain/entities/site_settings.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/bloc/site_settings_bloc.dart';

enum SitePhoneKind { main, consultation, feedback1, feedback2 }

class SiteSettingsCallButton extends StatelessWidget {
  const SiteSettingsCallButton({
    required this.kind,
    this.iconOnly = false,
    this.labelPrefix,
    this.prominentLabel,
    super.key,
  });

  final SitePhoneKind kind;
  final bool iconOnly;
  final String? labelPrefix;

  /// Если задана — заметная кнопка во всю ширину с этой подписью
  /// (например, «Аварийный менеджер»), звонок на тот же номер kind.
  final String? prominentLabel;

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<SiteSettingsBloc?>();
    final defaults = const SiteSettings();
    final fallbackPhone = switch (kind) {
      SitePhoneKind.main => defaults.phone,
      SitePhoneKind.consultation => defaults.consultationPhone,
      SitePhoneKind.feedback1 => defaults.feedbackPhone1,
      SitePhoneKind.feedback2 => defaults.feedbackPhone2,
    };
    if (bloc == null) {
      return _buildButton(context, fallbackPhone);
    }

    return BlocBuilder<SiteSettingsBloc, SiteSettingsState>(
      bloc: bloc,
      builder: (context, state) {
        final phone = state.maybeWhen(
          loaded: (settings) => switch (kind) {
            SitePhoneKind.main => settings.phone,
            SitePhoneKind.consultation => settings.consultationPhone,
            SitePhoneKind.feedback1 => settings.feedbackPhone1,
            SitePhoneKind.feedback2 => settings.feedbackPhone2,
          },
          orElse: () => fallbackPhone,
        );
        return _buildButton(context, phone);
      },
    );
  }

  Widget _buildButton(BuildContext context, String phone) {
    if (phone.trim().isEmpty) return const SizedBox.shrink();
    final link = Uri(scheme: 'tel', path: phone).toString();
    if (iconOnly) {
      return IconButton(
        tooltip: 'Позвонить: $phone',
        onPressed: () => const AppLinkHandler().open(context, link),
        icon: const Icon(Icons.call_outlined),
      );
    }

    if (prominentLabel != null) {
      return SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFF04840),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () => const AppLinkHandler().open(context, link),
          icon: const Icon(Icons.call_outlined),
          label: Text(
            prominentLabel!,
            style: TextTheme.of(context).bodyLarge
                ?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
          ),
        ),
      );
    }

    final label = labelPrefix == null ? phone : '$labelPrefix $phone';
    return TextButton.icon(
      style: TextButton.styleFrom(foregroundColor: const Color(0xFF315EFF)),
      onPressed: () => const AppLinkHandler().open(context, link),
      icon: const Icon(Icons.call_outlined),
      label: Text(label, style: TextTheme.of(context).bodyMedium),
    );
  }
}
