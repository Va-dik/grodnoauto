import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grodno_sto/src/core/presentation/pages/app_web_view_page.dart';
import 'package:url_launcher/url_launcher.dart';

class AppLinkHandler {
  const AppLinkHandler();

  Future<bool> open(BuildContext context, String value) async {
    if (value.trim().isEmpty || value.trim() == '#') return false;
    final uri = resolve(value);
    if (uri == null) {
      _showError(context);
      return false;
    }

    if (uri.scheme == 'http' || uri.scheme == 'https') {
      if (!context.mounted) return false;
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => AppWebViewPage(
            initialUri: uri,
            onExternalLink: (webViewContext, link) =>
                _openNativeLink(webViewContext, link),
          ),
        ),
      );
      return true;
    }

    return _openNativeLink(context, uri.toString());
  }

  Future<bool> _openNativeLink(BuildContext context, String value) async {
    final uri = resolve(value);
    if (uri == null || (uri.scheme != 'tel' && uri.scheme != 'mailto')) {
      _showError(context);
      return false;
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && context.mounted) _showError(context);
      return opened;
    } on PlatformException {
      if (context.mounted) _showError(context);
      return false;
    }
  }

  Uri? resolve(String value) {
    final link = value.trim();
    if (link.isEmpty || link == '#') return null;

    // Относительные веб-ссылки блоков ведут на публичный сайт,
    // а не на API-домен (landing): страниц вида /contact-us там нет.
    final siteRoot = Uri.parse('https://grodnoauto.by/');
    final hostPattern = RegExp(
      r'^(?:[\w-]+\.)+[a-zA-Z]{2,}(?::\d+)?(?:[/?#].*)?$',
    );
    if (hostPattern.hasMatch(link)) {
      return Uri.tryParse('https://$link');
    }

    final parsed = Uri.tryParse(link);
    if (parsed == null) return null;
    if (parsed.hasScheme) {
      return switch (parsed.scheme.toLowerCase()) {
        'http' || 'https' || 'mailto' => parsed,
        'tel' => _normalizeTelephoneUri(parsed),
        _ => null,
      };
    }

    return siteRoot.resolveUri(parsed);
  }

  Uri? _normalizeTelephoneUri(Uri uri) {
    final number = Uri.decodeComponent(uri.path)
        .replaceAll(RegExp(r'[^\d+]'), '');
    if (number.isEmpty) return null;
    return uri.replace(path: number);
  }

  void _showError(BuildContext context) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Не удалось открыть ссылку.')));
  }
}
