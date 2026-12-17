import 'dart:async';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AppWebViewPage extends StatefulWidget {
  const AppWebViewPage({
    super.key,
    required this.initialUri,
    required this.onExternalLink,
  });

  final Uri initialUri;
  final Future<bool> Function(BuildContext context, String link) onExternalLink;

  @override
  State<AppWebViewPage> createState() => _AppWebViewPageState();
}

class _AppWebViewPageState extends State<AppWebViewPage> {
  late final WebViewController _controller;
  int _progress = 0;
  // Системный «назад» сначала шагает по истории WebView; страницу
  // закрываем только когда истории нет (см. _goBack).
  bool _allowPop = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) setState(() => _progress = progress);
          },
          onPageStarted: (_) {
            if (mounted) {
              setState(() {
                _progress = 0;
                _errorMessage = null;
              });
            }
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _progress = 100);
          },
          onNavigationRequest: _handleNavigationRequest,
          onWebResourceError: (error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() => _errorMessage = error.description);
            }
          },
        ),
      )
      ..loadRequest(widget.initialUri);
  }

  NavigationDecision _handleNavigationRequest(NavigationRequest request) {
    final uri = Uri.tryParse(request.url);
    if (uri == null) return NavigationDecision.prevent;
    if (uri.scheme == 'http' || uri.scheme == 'https') {
      return NavigationDecision.navigate;
    }

    unawaited(widget.onExternalLink(context, request.url));
    return NavigationDecision.prevent;
  }

  bool _goingBack = false;

  Future<void> _goBack() async {
    if (_goingBack) return;
    _goingBack = true;
    try {
      if (await _controller.canGoBack()) {
        await _controller.goBack();
      } else if (mounted) {
        // PopScope должен перестроиться с canPop=true до pop, иначе
        // первый pop отклоняется и страница закрывается со второго раза.
        setState(() => _allowPop = true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) Navigator.of(context).pop();
        });
      }
    } catch (_) {
      // Ошибка WebView при шаге назад не должна ронять страницу.
    } finally {
      _goingBack = false;
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: _allowPop,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop) unawaited(_goBack());
    },
    child: Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Назад',
        icon: const Icon(Icons.arrow_back),
        onPressed: _goBack,
      ),
      title: Text(
        widget.initialUri.host,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      actions: [
        IconButton(
          tooltip: 'Обновить',
          onPressed: () => _controller.reload(),
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: Column(
      children: [
        if (_progress < 100 && _errorMessage == null)
          LinearProgressIndicator(value: _progress / 100),
        Expanded(
          child: _errorMessage == null
              ? WebViewWidget(controller: _controller)
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.wifi_off_outlined, size: 40),
                        const SizedBox(height: 12),
                        Text(_errorMessage!, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () {
                            setState(() => _errorMessage = null);
                            _controller.reload();
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Повторить'),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    ),
    ),
  );
}
