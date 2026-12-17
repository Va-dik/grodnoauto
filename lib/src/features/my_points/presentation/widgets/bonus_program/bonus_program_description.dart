import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:grodno_sto/src/features/my_points/presentation/bloc/bonus_program_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class BonusProgramDescription extends StatelessWidget {
  const BonusProgramDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final titleMediumFontSize = Theme.of(context)
        .textTheme
        .titleMedium
        ?.fontSize;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: BlocBuilder<BonusProgramBloc, BonusProgramState>(
        builder: (context, state) => state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (message) => Column(
            children: [
              Text(message),
              TextButton(
                onPressed: () => context.read<BonusProgramBloc>().add(
                  const BonusProgramEvent.load(),
                ),
                child: const Text('Повторить'),
              ),
            ],
          ),
          loaded: (html) => HtmlWidget(
            html,
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.35,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            customStylesBuilder: (element) {
              switch (element.localName) {
                case 'ul':
                  return {
                    'list-style-type': 'none',
                    'margin': '0',
                    'padding': '0',
                  };
                case 'li':
                  return {'margin': '0'};
                case 'h4':
                  return {
                    'font-family': 'WixMadeforDisplay',
                    'font-size': '${titleMediumFontSize}px',
                    'font-weight': '700',
                    'margin': '0 0 8px',
                  };
                case 'p':
                  return {'margin': '0 0 12px'};
                case 'a':
                  return {'text-decoration': 'underline'};
              }
              return null;
            },
            onTapUrl: (url) => _openLink(context, url),
          ),
        ),
      ),
    );
  }

  Future<bool> _openLink(BuildContext context, String value) async {
    final link = value.trim();
    final uri = Uri.tryParse(link);
    if (uri == null || link.isEmpty || link == '#') {
      _showLinkError(context, 'Ссылка на документ не указана.');
      return false;
    }

    final target = uri.hasScheme
        ? uri
        : Uri.parse('https://grodnoauto.by/').resolveUri(uri);
    if (target.scheme != 'http' && target.scheme != 'https') {
      _showLinkError(context, 'Некорректная ссылка на документ.');
      return false;
    }

    try {
      final opened = await launchUrl(target, mode: LaunchMode.inAppWebView);
      if (!opened && context.mounted) {
        _showLinkError(context, 'Не удалось открыть ссылку.');
      }
      return opened;
    } on PlatformException {
      if (context.mounted) {
        _showLinkError(context, 'Не удалось открыть ссылку.');
      }
      return false;
    }
  }

  void _showLinkError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
