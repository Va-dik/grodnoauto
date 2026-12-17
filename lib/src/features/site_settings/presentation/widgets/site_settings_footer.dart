import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/bloc/site_settings_bloc.dart';

class SiteSettingsFooter extends StatelessWidget {
  const SiteSettingsFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<SiteSettingsBloc?>();
    if (bloc == null) return const SizedBox.shrink();

    return BlocBuilder<SiteSettingsBloc, SiteSettingsState>(
      bloc: bloc,
      builder: (context, state) => state.maybeWhen(
        loaded: (settings) => Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: const Color(0xFFF4F4F4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (settings.legalInfo.isNotEmpty)
                Text(
                  settings.legalInfo,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              if (settings.copyrightText.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  settings.copyrightText,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
        orElse: () => const SizedBox.shrink(),
      ),
    );
  }
}
