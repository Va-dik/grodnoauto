import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/notifications/data/datasources/remote/notification_remote_data_source.dart';
import 'package:grodno_sto/src/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:grodno_sto/src/features/notifications/presentation/pages/notifications_page.dart';

/// Фоновый обработчик FCM. Должен быть top-level: выполняется в отдельном
/// изоляте, когда приложение свёрнуто или закрыто. Уведомление с
/// notification-payload система показывает сама, здесь только инициализация
/// Firebase, чтобы плагин мог обработать сообщение.
const String _expectedIosBundleId = 'by.grodnoauto.app';
const String _pushChannelId = 'grodno_notifications';
const String _pushChannelName = 'Уведомления';
const String _pushChannelDescription =
    'Уведомления Гродноавтосервиса: заявки, акции и бонусы';

/// Инициализация Firebase с защитой от чужих/неполных конфигов.
///
/// Пока клиент не дал настоящие google-services.json и
/// GoogleService-Info.plist, push просто выключен: приложение обязано
/// собираться, запускаться и работать без него. На Android плагин
/// google-services применяется в Gradle только при совпадении package
/// name, поэтому здесь initializeApp() честно упадёт и будет пойман.
/// На iOS дополнительно сверяем bundle id из plist: чужой конфиг мог
/// успешно поднять Firebase чужого проекта.
Future<bool> _initializeFirebase() async {
  try {
    final app = Firebase.apps.isEmpty
        ? await Firebase.initializeApp()
        : Firebase.app();
    final iosBundleId = app.options.iosBundleId;
    if (defaultTargetPlatform == TargetPlatform.iOS &&
        iosBundleId != null &&
        iosBundleId.isNotEmpty &&
        iosBundleId != _expectedIosBundleId) {
      log(
        'Push: Firebase config bundle id mismatch '
        '($iosBundleId != $_expectedIosBundleId), push disabled',
      );
      await app.delete();
      return false;
    }
    return true;
  } catch (error, stackTrace) {
    log('Push: Firebase init failed', error: error, stackTrace: stackTrace);
    return false;
  }
}

NotificationDetails _pushNotificationDetails() {
  return const NotificationDetails(
    android: AndroidNotificationDetails(
      _pushChannelId,
      _pushChannelName,
      channelDescription: _pushChannelDescription,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );
}

String _pushPayload(Map<String, dynamic> data) {
  return jsonEncode(
    data.map((key, value) => MapEntry(key, value.toString())),
  );
}

Future<void> _showLocalPush(
  FlutterLocalNotificationsPlugin plugin,
  RemoteMessage message,
) async {
  final title =
      message.notification?.title ?? message.data['title']?.toString();
  final body =
      message.notification?.body ??
      message.data['body']?.toString() ??
      message.data['message']?.toString();
  if ((title == null || title.isEmpty) && (body == null || body.isEmpty)) {
    return;
  }
  final idSource = message.messageId ?? '$title|$body|${message.sentTime}';
  final id = idSource.hashCode & 0x7fffffff;
  await plugin.show(
    id == 0 ? 1 : id,
    title,
    body,
    _pushNotificationDetails(),
    payload: _pushPayload(message.data),
  );
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    DartPluginRegistrant.ensureInitialized();
    if (!await _initializeFirebase()) return;

    // Сообщение с notification-payload система показывает сама.
    // Data-only сообщение в фоне/закрытом состоянии иначе потеряется,
    // поэтому показываем его локальным уведомлением.
    if (message.notification != null) return;
    final plugin = FlutterLocalNotificationsPlugin();
    await plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    await plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            _pushChannelId,
            _pushChannelName,
            description: _pushChannelDescription,
            importance: Importance.high,
          ),
        );
    await _showLocalPush(plugin, message);
  } catch (error, stackTrace) {
    log(
      'Push: background handler failed',
      error: error,
      stackTrace: stackTrace,
    );
  }
}

/// Push-уведомления (FCM) со стороны приложения.
///
/// Firebase инициализируется без options — из нативных конфигов
/// (google-services.json / GoogleService-Info.plist), поэтому код работает
/// и до, и после `flutterfire configure`.
///
/// Эндпоинта токенов на бэке пока нет: отправка/удаление токена тихо
/// переживают 404 и ошибки сети и не ломают вход, выход и старт.
final class PushNotificationService {
  PushNotificationService._();

  static final PushNotificationService instance = PushNotificationService._();

  static const String _channelId = _pushChannelId;
  static const String _channelName = _pushChannelName;
  static const String _channelDescription = _pushChannelDescription;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  GlobalKey<NavigatorState>? _navigatorKey;
  Future<void>? _initializing;
  bool _initializingInProgress = false;
  bool _firebaseReady = false;
  bool _hasAuthenticatedSession = false;
  String? _currentToken;
  String? _lastSentToken;
  StreamSubscription<void>? _sessionExpiredSubscription;
  bool _fcmListenersRegistered = false;
  bool _launchDetailsHandled = false;
  Future<void>? _syncTokenFuture;
  Future<void>? _sendTokenFuture;
  String? _sendingToken;

  /// Регистрировать как можно раньше в main(), до runApp и до остальной
  /// инициализации: при холодном старте по пушу обработчик должен уже
  /// стоять. Firebase внутри обработчика инициализируется сам.
  static void registerBackgroundHandler() {
    try {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    } catch (error, stackTrace) {
      log(
        'Push: background handler registration failed',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Инициализация при старте приложения. Не блокирует старт и не падает
  /// при сбое Firebase. Если Firebase не поднялся, следующий вызов
  /// (например, syncToken при входе) повторяет инициализацию, а не
  /// возвращает навсегда завершённый future первой попытки.
  Future<void> initialize({required GlobalKey<NavigatorState> navigatorKey}) {
    _navigatorKey = navigatorKey;
    _ensureSessionExpiryListener();
    final existing = _initializing;
    if (existing != null && (_initializingInProgress || _firebaseReady)) {
      return existing;
    }
    _initializingInProgress = true;
    return _initializing = _initialize().whenComplete(
      () => _initializingInProgress = false,
    );
  }

  /// Сессия истекла через интерцептор (refresh 401/403): push-токен больше
  /// не привязан к пользователю, onTokenRefresh не должен слать его без JWT,
  /// а следующий вход должен перепривязать токен заново.
  void _ensureSessionExpiryListener() {
    if (_sessionExpiredSubscription != null) return;
    try {
      _sessionExpiredSubscription = UserJwtTokenStorageImpl().sessionExpired
          .listen((_) {
            _hasAuthenticatedSession = false;
            _lastSentToken = null;
          });
    } catch (error, stackTrace) {
      log(
        'Push: session expiry listener failed',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _initialize() async {
    _firebaseReady = await _initializeFirebase();

    try {
      await _initializeLocalNotifications();
    } catch (error, stackTrace) {
      log(
        'Push: local notifications init failed',
        error: error,
        stackTrace: stackTrace,
      );
    }

    if (!_firebaseReady) return;

    try {
      await FirebaseMessaging.instance.setAutoInitEnabled(true);
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      // Foreground показываем сами локальным уведомлением, поэтому
      // системный показ на iOS отключаем, чтобы не было дублей.
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
            alert: false,
            badge: false,
            sound: false,
          );
      if (!_fcmListenersRegistered) {
        _fcmListenersRegistered = true;
        FirebaseMessaging.onMessage.listen(
          _showForegroundNotification,
          onError: (Object error, StackTrace stackTrace) => log(
            'Push: foreground stream failed',
            error: error,
            stackTrace: stackTrace,
          ),
        );
        FirebaseMessaging.onMessageOpenedApp.listen(
          (message) => unawaited(_openFromData(message.data)),
          onError: (Object error, StackTrace stackTrace) => log(
            'Push: opened-app stream failed',
            error: error,
            stackTrace: stackTrace,
          ),
        );
        FirebaseMessaging.instance.onTokenRefresh.listen(
          (token) {
            _currentToken = token;
            if (_hasAuthenticatedSession) {
              unawaited(_sendToken(token));
            }
          },
          onError: (Object error, StackTrace stackTrace) => log(
            'Push: token refresh stream failed',
            error: error,
            stackTrace: stackTrace,
          ),
        );
      }

      final initialMessage = await FirebaseMessaging.instance
          .getInitialMessage();
      if (initialMessage != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          unawaited(_openFromData(initialMessage.data));
        });
      }
    } catch (error, stackTrace) {
      log('Push: FCM setup failed', error: error, stackTrace: stackTrace);
    }
  }

  Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    // Разрешение запрашиваем позже, при авторизации, а не на холодном старте.
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );
    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) {
        unawaited(_openFromPayload(response.payload));
      },
    );
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            _channelId,
            _channelName,
            description: _channelDescription,
            importance: Importance.high,
          ),
        );

    // Холодный старт тапом по локальному уведомлению (foreground-push,
    // показанный нами самими): FCM getInitialMessage его не отдаёт.
    if (!_launchDetailsHandled) {
      _launchDetailsHandled = true;
      final launchDetails = await _localNotifications
          .getNotificationAppLaunchDetails();
      final response = launchDetails?.notificationResponse;
      if (launchDetails?.didNotificationLaunchApp == true &&
          response != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          unawaited(_openFromPayload(response.payload));
        });
      }
    }
  }

  /// Вызывать после успешного входа/регистрации и при checkAuth=authenticated:
  /// запрашивает разрешение и отправляет актуальный токен на сервер.
  Future<void> syncToken() {
    final existing = _syncTokenFuture;
    if (existing != null) return existing;
    return _syncTokenFuture = _syncTokenOnce().whenComplete(
      () => _syncTokenFuture = null,
    );
  }

  Future<void> _syncTokenOnce() async {
    _ensureSessionExpiryListener();
    if (!_hasAuthenticatedSession) {
      // Новая сессия (вход после выхода/истечения): токен надо привязать
      // к текущему пользователю заново, даже если FCM-токен тот же и
      // unregister у предыдущего пользователя не удался.
      _lastSentToken = null;
    }
    _hasAuthenticatedSession = true;
    try {
      final navigatorKey = _navigatorKey;
      if (navigatorKey != null) {
        await initialize(navigatorKey: navigatorKey);
      }
      if (!_firebaseReady || !_hasAuthenticatedSession) return;

      final settings = await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      // Android 13+: разрешение на показ локальных уведомлений.
      await _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        log('Push: notification permission denied');
      }

      // iOS: FCM-токен нельзя получить, пока APNs не выдал свой токен.
      // После вставки клиентских данных (APNs-ключ в Firebase) это
      // обычно мгновенно, но на первом запуске возможна задержка.
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        String? apnsToken;
        for (var attempt = 0; attempt < 10; attempt++) {
          apnsToken = await FirebaseMessaging.instance.getAPNSToken();
          if (apnsToken != null && apnsToken.isNotEmpty) break;
          await Future<void>.delayed(const Duration(milliseconds: 500));
        }
        if (apnsToken == null || apnsToken.isEmpty) {
          log('Push: APNs token is not available yet');
          return;
        }
      }

      final token = await FirebaseMessaging.instance.getToken().timeout(
        const Duration(seconds: 10),
      );
      if (token == null || token.isEmpty) return;
      _currentToken = token;
      await _sendToken(token);
    } catch (error, stackTrace) {
      // Нет APNs-ключа, нет сети, нет разрешения — не повод ломать вход.
      log('Push: token sync failed', error: error, stackTrace: stackTrace);
    }
  }

  /// Вызывать при выходе ДО удаления JWT: сервер должен забыть токен
  /// этого устройства для текущего пользователя.
  Future<void> unregisterToken() async {
    _hasAuthenticatedSession = false;
    try {
      // Если привязка токена ещё летит на сервер, DELETE должен уйти
      // после неё, иначе POST может приземлиться позже и снова
      // привязать устройство к вышедшему пользователю.
      await _sendTokenFuture?.timeout(const Duration(seconds: 2));
      final token =
          _currentToken ??
          (_firebaseReady
              ? await FirebaseMessaging.instance.getToken().timeout(
                  const Duration(seconds: 5),
                )
              : null);
      if (token == null || token.isEmpty) return;
      final response = await ApiClient()
          .request(
            endpoint: ApiUrlsConstant.pushToken,
            method: HttpMethodsEnum.delete,
            body: {'push_token': token, 'platform': _platformName},
            requiresAuth: true,
          )
          .timeout(const Duration(seconds: 5));
      _ensureSuccess(response.data);
    } catch (error, stackTrace) {
      // Эндпоинта на бэке пока нет (404) — выход из аккаунта не блокируем.
      log(
        'Push: token unregister failed',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      // И при неудаче тоже: иначе тот же FCM-токен не перепривяжется
      // к следующему пользователю на этом устройстве.
      _lastSentToken = null;
    }
  }

  Future<void> _sendToken(String token) {
    if (token == _lastSentToken) return Future<void>.value();
    final existing = _sendTokenFuture;
    if (existing != null && _sendingToken == token) return existing;
    _sendingToken = token;
    return _sendTokenFuture = _sendTokenOnce(token).whenComplete(() {
      if (_sendingToken == token) {
        _sendingToken = null;
        _sendTokenFuture = null;
      }
    });
  }

  Future<void> _sendTokenOnce(String token) async {
    try {
      final response = await ApiClient()
          .request(
            endpoint: ApiUrlsConstant.pushToken,
            method: HttpMethodsEnum.post,
            body: {'push_token': token, 'platform': _platformName},
            requiresAuth: true,
          )
          .timeout(const Duration(seconds: 10));
      _ensureSuccess(response.data);
      // Сессия могла смениться, пока запрос летел: не помечаем токен
      // привязанным, если пользователь уже вышел.
      if (_hasAuthenticatedSession) {
        _lastSentToken = token;
      }
    } catch (error, stackTrace) {
      // Эндпоинта на бэке пока нет (404): токен отправим при следующем
      // входе/обновлении, когда серверная часть появится.
      log('Push: token send failed', error: error, stackTrace: stackTrace);
    }
  }

  /// HTTP 200 с `success: false` — отказ бэка, а не успешная привязка.
  void _ensureSuccess(Object? data) {
    if (data is Map && data['success'] == false) {
      throw StateError('Push token request rejected: success=false');
    }
  }

  String get _platformName => switch (defaultTargetPlatform) {
    TargetPlatform.iOS => 'ios',
    TargetPlatform.android => 'android',
    _ => defaultTargetPlatform.name,
  };

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    try {
      await _showLocalPush(_localNotifications, message);
    } catch (error, stackTrace) {
      log(
        'Push: foreground notification failed',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _openFromPayload(String? payload) async {
    if (payload == null || payload.isEmpty) {
      await _openFromData(const {});
      return;
    }
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) {
        await _openFromData(
          decoded.map((key, value) => MapEntry(key.toString(), value)),
        );
        return;
      }
    } catch (error, stackTrace) {
      log('Push: bad local payload', error: error, stackTrace: stackTrace);
    }
    await _openFromData(const {});
  }

  /// Тап по пушу: по data id открываем детали уведомления, без id или при
  /// ошибке загрузки — список уведомлений. На push без data не падаем.
  Future<void> _openFromData(Map<String, dynamic> data) async {
    try {
      final navigator = await _waitForNavigator();
      if (navigator == null) return;
      await _waitForAuthCheck(navigator.context);

      final id = _notificationIdFromData(data);
      if (id != null) {
        final repository = NotificationRepositoryImpl(
          remoteDataSource: NotificationRemoteDataSourceImpl(
            apiClient: ApiClient(),
          ),
        );
        final result = await repository.getNotification(id: id);
        var opened = false;
        result.when(
          success: (notification) {
            opened = true;
            unawaited(repository.markNotificationRead(id: id));
            navigator.push<void>(
              MaterialPageRoute<void>(
                builder: (_) =>
                    NotificationDetailsPage(notification: notification),
              ),
            );
          },
          failure: (_) {},
        );
        if (opened) return;
      }
      navigator.push<void>(
        MaterialPageRoute<void>(builder: (_) => const NotificationsPage()),
      );
    } catch (error, stackTrace) {
      log('Push: open from push failed', error: error, stackTrace: stackTrace);
    }
  }

  int? _notificationIdFromData(Map<String, dynamic> data) {
    for (final key in const ['notification_id', 'notificationId', 'id']) {
      final value = data[key];
      if (value is int) return value;
      final parsed = int.tryParse(value?.toString() ?? '');
      if (parsed != null) return parsed;
    }
    return null;
  }

  Future<NavigatorState?> _waitForNavigator() async {
    for (var attempt = 0; attempt < 20; attempt++) {
      final navigator = _navigatorKey?.currentState;
      if (navigator != null && navigator.mounted) return navigator;
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
    return null;
  }

  /// При запуске из закрытого состояния checkAuth может ещё идти: ждём,
  /// чтобы не показать гостевой экран авторизованному пользователю.
  Future<void> _waitForAuthCheck(BuildContext context) async {
    for (var attempt = 0; attempt < 20; attempt++) {
      if (!context.mounted) return;
      final isLoading = context.read<SmsAuthBloc>().state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      );
      if (!isLoading) return;
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
  }
}
