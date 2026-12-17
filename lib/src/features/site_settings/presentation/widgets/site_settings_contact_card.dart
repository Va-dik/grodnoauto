import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/bloc/site_settings_bloc.dart';

class SiteSettingsContactCard extends StatelessWidget {
  const SiteSettingsContactCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<SiteSettingsBloc?>();
    if (bloc == null) return const SizedBox.shrink();

    return BlocBuilder<SiteSettingsBloc, SiteSettingsState>(
      bloc: bloc,
      builder: (context, state) => state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Padding(
          padding: EdgeInsets.all(20),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (message) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message),
              TextButton(
                onPressed: () => context.read<SiteSettingsBloc>().add(
                  const SiteSettingsEvent.load(),
                ),
                child: const Text('Повторить'),
              ),
            ],
          ),
        ),
        loaded: (settings) => Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF4F4F4),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Контакты',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              _ContactLine(label: 'Адрес', value: settings.address),
              _ContactLine(label: 'Время работы', value: settings.workTime),
              _LinkLine(
                label: 'Телефон',
                value: settings.phone,
                uri: Uri(scheme: 'tel', path: settings.phone).toString(),
              ),
              _LinkLine(
                label: 'Короткий номер',
                value: settings.shortNumber,
                uri: Uri(scheme: 'tel', path: settings.shortNumber).toString(),
              ),
              _LinkLine(
                label: 'Консультации',
                value: settings.consultationPhone,
                uri: Uri(
                  scheme: 'tel',
                  path: settings.consultationPhone,
                ).toString(),
              ),
              _LinkLine(
                label: 'Обратная связь',
                value: settings.feedbackPhone1,
                uri: Uri(
                  scheme: 'tel',
                  path: settings.feedbackPhone1,
                ).toString(),
              ),
              _LinkLine(
                label: 'Обратная связь',
                value: settings.feedbackPhone2,
                uri: Uri(
                  scheme: 'tel',
                  path: settings.feedbackPhone2,
                ).toString(),
              ),
              _LinkLine(
                label: 'Сервис',
                value: settings.emailService,
                uri: Uri(
                  scheme: 'mailto',
                  path: settings.emailService,
                ).toString(),
              ),
              _LinkLine(
                label: 'Маркетинг',
                value: settings.emailMarketing,
                uri: Uri(
                  scheme: 'mailto',
                  path: settings.emailMarketing,
                ).toString(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactLine extends StatelessWidget {
  const _ContactLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Text('$label: $value'),
  );
}

class _LinkLine extends StatelessWidget {
  const _LinkLine({
    required this.label,
    required this.value,
    required this.uri,
  });

  final String label;
  final String value;
  final String uri;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: InkWell(
      onTap: () => const AppLinkHandler().open(context, uri),
      child: Text(
        '$label: $value',
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(decoration: TextDecoration.underline),
      ),
    ),
  );
}
