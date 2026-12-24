import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/notifications/data/datasources/remote/notification_remote_data_source.dart';
import 'package:grodno_sto/src/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification.dart'
    as notification_entity;
import 'package:grodno_sto/src/features/notifications/domain/entities/notification_page.dart';
import 'package:grodno_sto/src/features/notifications/presentation/bloc/notifications_bloc.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Уведомления',
        message: 'Войдите, чтобы просматривать уведомления.',
      );
    }

    final repository = NotificationRepositoryImpl(
      remoteDataSource: NotificationRemoteDataSourceImpl(
        apiClient: ApiClient(),
      ),
    );
    return BlocProvider(
      create: (_) =>
          NotificationsBloc(repository: repository)
            ..add(const NotificationsEvent.load()),
      child: const NotificationsView(),
    );
  }
}

class NotificationsTab extends StatelessWidget {
  const NotificationsTab({super.key});

  @override
  Widget build(BuildContext context) => isAuthenticated(context)
      ? const Scaffold(body: NotificationsContent())
      : const GuestAccessPage(
          title: 'Уведомления',
          message: 'Войдите, чтобы просматривать уведомления.',
        );
}

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const CustomAppBar(title: null),
    body: isAuthenticated(context)
        ? const NotificationsContent()
        : const GuestAccessPage(
            title: 'Уведомления',
            message: 'Войдите, чтобы просматривать уведомления.',
          ),
  );
}

class NotificationsContent extends StatefulWidget {
  const NotificationsContent({super.key});

  @override
  State<NotificationsContent> createState() => _NotificationsContentState();
}

class _NotificationsContentState extends State<NotificationsContent> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 240) {
      context.read<NotificationsBloc>().add(
        const NotificationsEvent.loadMore(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotificationsBloc, NotificationsState>(
      // Только на новое сообщение/выбор: тихое обновление по Pusher
      // сохраняет selectedNotification и не должно заново открывать
      // экран деталей поверх уже открытого.
      listenWhen: (previous, current) {
        final previousMessage = previous.maybeWhen(
          ready: (_, _, _, message, _) => message,
          orElse: () => null,
        );
        final previousSelected = previous.maybeWhen(
          ready: (_, _, _, _, selected) => selected,
          orElse: () => null,
        );
        return current.maybeWhen(
          ready: (page, _, _, message, selected) =>
              (message != null && message != previousMessage) ||
              (selected != null && selected != previousSelected),
          orElse: () => false,
        );
      },
      listener: (context, state) {
        state.whenOrNull(
          ready: (page, _, _, message, selected) {
            if (message != null) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(AppSnackBar.custom(message: message));
            }
            if (selected != null) _showDetails(context, selected);
          },
        );
      },
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => _LoadError(
          message: message,
          onRetry: () => context.read<NotificationsBloc>().add(
            const NotificationsEvent.refresh(),
          ),
        ),
        ready: (page, isLoadingMore, isBusy, _, _) => _buildList(
          context,
          page,
          isLoadingMore: isLoadingMore,
          isBusy: isBusy,
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    NotificationPage page, {
    required bool isLoadingMore,
    required bool isBusy,
  }) {
    return Stack(
      children: [
        AdaptiveContent(
          child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Уведомления',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      page.unreadCount == 0
                          ? 'Все уведомления прочитаны'
                          : '',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Отметить все прочитанными',
                    onPressed: isBusy || page.unreadCount == 0
                        ? null
                        : () => context.read<NotificationsBloc>().add(
                            const NotificationsEvent.markAllRead(),
                          ),
                    icon: const Icon(Icons.done_all),
                  ),
                  IconButton(
                    tooltip: 'Удалить все уведомления',
                    onPressed: isBusy || page.notifications.isEmpty
                        ? null
                        : () => _confirmDeleteAll(context),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
              Expanded(
                child: page.notifications.isEmpty
                    ? RefreshIndicator(
                        onRefresh: () => _refresh(context),
                        child: SingleChildScrollView(
                          child: Column(
                            children: const [
                              SizedBox(height: 120),
                              Center(child: Text('Уведомлений пока нет.')),
                            ],
                          ),
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () => _refresh(context),
                        child: Builder(
                          builder: (context) {
                            // Секции: непрочитанные сверху, прочитанные
                            // ниже; внутри секции порядок сервера.
                            // Пустая секция не показывается.
                            final unread = page.notifications
                                .where((n) => !n.isRead)
                                .toList();
                            final read = page.notifications
                                .where((n) => n.isRead)
                                .toList();
                            final entries = <Object>[
                              if (unread.isNotEmpty) ...[
                                'Непрочитанные · ${page.unreadCount}',
                                ...unread,
                              ],
                              if (read.isNotEmpty) ...['Прочитанные', ...read],
                            ];
                            return ListView.separated(
                              controller: _scrollController,
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
                              itemCount:
                                  entries.length + (isLoadingMore ? 1 : 0),
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                if (index == entries.length) {
                                  return const Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }
                                final entry = entries[index];
                                if (entry is String) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      top: index == 0 ? 4 : 12,
                                      bottom: 2,
                                    ),
                                    child: Text(
                                      entry,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            color: const Color(0xFF989AAB),
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.4,
                                          ),
                                    ),
                                  );
                                }
                                final notification =
                                    entry as notification_entity.Notification;
                                return _NotificationTile(
                                  notification: notification,
                                  enabled: !isBusy,
                                  onTap: () =>
                                      context.read<NotificationsBloc>().add(
                                        NotificationsEvent.openNotification(
                                          notification.id,
                                        ),
                                      ),
                                  onMarkRead: () =>
                                      context.read<NotificationsBloc>().add(
                                        NotificationsEvent.markRead(
                                          notification.id,
                                        ),
                                      ),
                                  onDelete: () =>
                                      _confirmDelete(context, notification),
                                );
                              },
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        )),
        if (isBusy)
          const ColoredBox(
            color: Color(0x22000000),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
  }

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<NotificationsBloc>();
    bloc.add(const NotificationsEvent.refresh());
    await bloc.stream.firstWhere(
      (state) => state.maybeWhen(
        ready: (_, _, _, _, _) => true,
        error: (_) => true,
        orElse: () => false,
      ),
    );
  }

  Future<void> _showDetails(
    BuildContext context,
    notification_entity.Notification notification,
  ) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => NotificationDetailsPage(notification: notification),
      ),
    );
    if (context.mounted) {
      context.read<NotificationsBloc>().add(
        const NotificationsEvent.clearSelection(),
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    notification_entity.Notification notification,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Удалить уведомление?'),
        content: Text(notification.title ?? 'Уведомление'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            style: DialogActionButtonStyle.secondaryText,
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: DialogActionButtonStyle.primaryFilled,
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
    if (shouldDelete == true && context.mounted) {
      context.read<NotificationsBloc>().add(
        NotificationsEvent.deleteNotification(notification.id),
      );
    }
  }

  Future<void> _confirmDeleteAll(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Удалить все уведомления?'),
        content: const Text('Это действие нельзя отменить.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            style: DialogActionButtonStyle.secondaryText,
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: DialogActionButtonStyle.primaryFilled,
            child: const Text('Удалить все'),
          ),
        ],
      ),
    );
    if (shouldDelete == true && context.mounted) {
      context.read<NotificationsBloc>().add(
        const NotificationsEvent.deleteAll(),
      );
    }
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.notification,
    required this.enabled,
    required this.onTap,
    required this.onMarkRead,
    required this.onDelete,
  });

  final notification_entity.Notification notification;
  final bool enabled;
  final VoidCallback onTap;
  final VoidCallback onMarkRead;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final indicatorColor = _notificationColor(notification.type);
    final borderRadius = BorderRadius.circular(16);
    final isUnread = !notification.isRead;

    return Container(
      decoration: BoxDecoration(
        color: isUnread ? Colors.white : const Color(0xFFF4F4F4),
        borderRadius: borderRadius,
        border: Border.all(
          color: isUnread
              ? indicatorColor.withValues(alpha: 0.35)
              : const Color(0xFFEAEAEA),
        ),
        boxShadow: isUnread
            ? const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 6, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 19,
                  backgroundColor: indicatorColor.withValues(alpha: 0.14),
                  child: Icon(
                    Icons.notifications_none_rounded,
                    size: 20,
                    color: indicatorColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notification.title ?? 'Уведомление',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: isUnread
                              ? Colors.black
                              : const Color(0xFF5A5E66),
                        ),
                      ),
                      if ((notification.message ?? '').trim().isNotEmpty) ...[
                        const SizedBox(height: 4),
                        // В списке — только превью на 3 строки обычным
                        // текстом, полный текст — на экране деталей.
                        Text(
                          _notificationPreview(notification.message ?? ''),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF5A5E66),
                            height: 1.35,
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.schedule_rounded,
                            size: 14,
                            color: Color(0xFF989AAB),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatNotificationDate(notification.createdAt),
                            style: textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF989AAB),
                            ),
                          ),
                          if (isUnread) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: indicatorColor.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Новое',
                                style: textTheme.bodySmall?.copyWith(
                                  color: indicatorColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  enabled: enabled,
                  padding: EdgeInsets.zero,
                  color: const Color(0xFFF4F4F4),
                  constraints: const BoxConstraints(
                    minWidth: 80,
                    maxWidth: 220,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  menuPadding: EdgeInsets.zero,
                  onSelected: (value) {
                    if (value == 'read') onMarkRead();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (context) => [
                    if (!notification.isRead)
                      const PopupMenuItem(
                        value: 'read',
                        height: 40,
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('Отметить прочитанным'),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      height: 40,
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('Удалить'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Повторить'),
          ),
        ],
      ),
    ),
  );
}

class NotificationDetailsPage extends StatelessWidget {
  const NotificationDetailsPage({super.key, required this.notification});

  final notification_entity.Notification notification;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = _notificationColor(notification.type);
    final hasImage = notification.image?.trim().isNotEmpty == true;
    final hasMessage = notification.message?.trim().isNotEmpty == true;
    final hasLink = notification.linkUrl?.trim().isNotEmpty == true;
    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: AdaptiveContent(
        child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: color.withValues(alpha: 0.14),
                child: Icon(
                  Icons.notifications_none_rounded,
                  size: 23,
                  color: color,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title ?? 'Уведомление',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 14,
                          color: Color(0xFF989AAB),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatNotificationDate(notification.createdAt),
                          style: textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF989AAB),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (hasImage) ...[
            const SizedBox(height: 18),
            // Картинка по своим пропорциям, без обрезки: ширина —
            // по экрану, высота — какая получится. Тап — на весь экран.
            GestureDetector(
              onTap: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => _NotificationImagePage(
                    imageUrl: notification.image!.trim(),
                  ),
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  notification.image!.trim(),
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  loadingBuilder: (context, child, progress) =>
                      progress == null
                      ? child
                      : const SizedBox(
                          height: 220,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ),
          ],
          if (hasMessage) ...[
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEAEAEA)),
              ),
              child: _NotificationMessage(
                notification.message!,
                textStyle: textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF2B2E35),
                  height: 1.45,
                ),
              ),
            ),
          ],
          if (hasLink) ...[
            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onPressed: () => const AppLinkHandler().open(
                  context,
                  notification.linkUrl!.trim(),
                ),
                child: const Text('Открыть ссылку'),
              ),
            ),
          ],
        ],
      )),
    );
  }
}

/// Картинка уведомления на весь экран: щипок для зума, тап или
/// крестик — закрыть.
class _NotificationImagePage extends StatelessWidget {
  const _NotificationImagePage({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Белый фон: картинка может быть чёрной на прозрачном фоне,
      // на чёрном её не видно.
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                // InteractiveViewer отдаёт ребёнку неограниченный размер,
                // поэтому картинке задаём размер экрана явно, иначе
                // она схлопывается в ноль и экран просто чёрный.
                child: SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  height: MediaQuery.sizeOf(context).height,
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) =>
                        progress == null
                        ? child
                        : const Center(
                            child: CircularProgressIndicator(
                              color: Colors.black,
                            ),
                          ),
                    errorBuilder: (_, _, _) => const Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: Colors.black38,
                        size: 48,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.black), 
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationMessage extends StatelessWidget {
  const _NotificationMessage(this.message, {required this.textStyle});

  final String message;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) => HtmlWidget(
    _normalizeNotificationHtml(message),
    textStyle: textStyle,
    customStylesBuilder: (element) {
      if (element.localName == 'p') return {'margin': '0'};
      if (element.localName == 'a') {
        return {'text-decoration': 'underline'};
      }
      return null;
    },
    onTapUrl: (url) => const AppLinkHandler().open(context, url),
  );
}

/// Цвет уведомления из админки (поле type): красный / оранжевый /
/// синий, оттенки как кружки в админке. Неизвестный — серый.
Color _notificationColor(String? type) => switch (type) {
  'red' => const Color(0xFFD96C5F),
  'blue' => const Color(0xFF6B8FE0),
  'orange' => const Color(0xFFD99A3D),
  _ => const Color(0xFFB8BCC4),
};

String _formatNotificationDate(String value) {
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return 'Дата неизвестна';

  return '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}.${date.year} '
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';
}

/// Превью для списка: HTML в обычный текст одной строкой.
String _notificationPreview(String value) => _normalizeNotificationHtml(value)
    .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), ' ')
    .replaceAll(RegExp(r'</(p|div|li)>', caseSensitive: false), ' ')
    .replaceAll(RegExp(r'<[^>]*>'), '')
    .replaceAll('&nbsp;', ' ')
    .replaceAll('&amp;', '&')
    .replaceAll('&quot;', '"')
    .replaceAll('&#39;', "'")
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

String _normalizeNotificationHtml(String value) {
  final unescaped = value.replaceAllMapped(
    RegExp(r'&lt;/?[a-zA-Z][^&]*?&gt;'),
    (match) =>
        match.group(0)!.replaceAll('&lt;', '<').replaceAll('&gt;', '>'),
  );
  // В админке текст часто вставляют с белым цветом (копипаст с тёмного
  // фона) — на светлой карточке он нечитаем. Цвет и фон из HTML
  // вырезаем, текст красится нашим стилем.
  return unescaped
      .replaceAll(RegExp(r'(?<![-\w])color\s*:[^;"'"'"']*;?'), '')
      .replaceAll(RegExp(r'background(-color)?\s*:[^;"'"'"']*;?'), '')
      .replaceAll(RegExp(r'\scolor\s*=\s*"[^"]*"'), '');
}
