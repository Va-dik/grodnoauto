import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/core/presentation/pages/app_web_view_page.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';

/// Конфигурация одного места формы из админки сайта
/// (`GET /api/forms`): та же настройка, что управляет сайтом.
class FormPlacementConfig {
  const FormPlacementConfig({
    required this.key,
    required this.isActive,
    required this.isBitrix,
    this.formUrl,
  });

  final String key;
  final bool isActive;
  final bool isBitrix;
  final String? formUrl;

  bool get opensBitrix =>
      isActive && isBitrix && formUrl != null && formUrl!.trim().isNotEmpty;
}

/// Загрузка и кэш конфигурации форм.
///
/// Недоступность API (офлайн, старый бэк без /forms) — не ошибка:
/// конфигурация считается отсутствующей, приложение ведёт себя как
/// раньше (нативные формы, кнопки на месте). Успешный ответ
/// кэшируется на время жизни приложения; неуспех не кэшируется,
/// чтобы следующее действие повторило запрос.
class FormPlacementService {
  FormPlacementService._();

  static final FormPlacementService instance = FormPlacementService._();

  Future<Map<String, FormPlacementConfig>>? _loading;
  Map<String, FormPlacementConfig>? _cache;

  Future<FormPlacementConfig?> config(String key) async {
    final placements = await _load();
    return placements[key];
  }

  Future<Map<String, FormPlacementConfig>> _load() {
    final cache = _cache;
    if (cache != null) return Future.value(cache);
    return _loading ??= _fetch().whenComplete(() => _loading = null);
  }

  Future<Map<String, FormPlacementConfig>> _fetch() async {
    try {
      final response = await ApiClient().request(
        endpoint: ApiUrlsConstant.forms,
        method: HttpMethodsEnum.get,
      );
      final data = response.data;
      final placements = <String, FormPlacementConfig>{};
      final raw = data is Map ? data['data'] : null;
      final list = raw is Map ? raw['placements'] : raw;
      if (list is List) {
        for (final item in list.whereType<Map>()) {
          final key = item['key']?.toString();
          if (key == null || key.isEmpty) continue;
          placements[key] = FormPlacementConfig(
            key: key,
            isActive: _asBool(item['is_active'], fallback: true),
            isBitrix: item['mode']?.toString().toLowerCase() == 'bitrix',
            formUrl: item['form_url']?.toString(),
          );
        }
      }
      if (placements.isNotEmpty) {
        _cache = placements;
      }
      return placements;
    } catch (_) {
      // Офлайн / старый бэк: нативное поведение, ничего не ломаем.
      return const {};
    }
  }

  static bool _asBool(Object? value, {required bool fallback}) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      return switch (value.trim().toLowerCase()) {
        '1' || 'true' || 'yes' || 'on' => true,
        '0' || 'false' || 'no' || 'off' => false,
        _ => fallback,
      };
    }
    return fallback;
  }
}

/// Открывает форму размещения по настройке админки:
/// выключено — ничего; Bitrix — форма во встроенном браузере
/// (гостю тоже, вход ей не нужен); native или нет конфигурации —
/// нативный экран приложения.
Future<void> openFormPlacement(
  BuildContext context, {
  required String key,
  required WidgetBuilder nativeBuilder,
}) async {
  final config = await FormPlacementService.instance.config(key);
  if (!context.mounted) return;
  if (config != null && !config.isActive) return;
  if (config != null && config.opensBitrix) {
    await const AppLinkHandler().open(context, config.formUrl!.trim());
    return;
  }
  await Navigator.of(
    context,
  ).push<void>(MaterialPageRoute<void>(builder: nativeBuilder));
}

/// Показывает [child], пока размещение включено (или конфигурация
/// ещё не загрузилась/недоступна — прежнее поведение). Выключенное
/// в админке размещение кнопку прячет.
class FormPlacementVisibility extends StatelessWidget {
  const FormPlacementVisibility({
    super.key,
    required this.placementKey,
    required this.child,
  });

  final String placementKey;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      FutureBuilder<FormPlacementConfig?>(
        future: FormPlacementService.instance.config(placementKey),
        builder: (context, snapshot) {
          final config = snapshot.data;
          if (config != null && !config.isActive) {
            return const SizedBox.shrink();
          }
          return child;
        },
      );
}


/// Bitrix-форма размещения как отдельный экран (WebView).
/// Используется, когда на форму пришли прямым переходом, а не
/// через [openFormPlacement].
class BitrixFormPage extends StatelessWidget {
  const BitrixFormPage({super.key, required this.formUrl});

  final String formUrl;

  @override
  Widget build(BuildContext context) {
    final uri = const AppLinkHandler().resolve(formUrl);
    if (uri == null) {
      return const Scaffold(
        body: Center(child: Text('Форма временно недоступна.')),
      );
    }
    return AppWebViewPage(
      initialUri: uri,
      onExternalLink: (webViewContext, link) =>
          const AppLinkHandler().open(webViewContext, link),
    );
  }
}
