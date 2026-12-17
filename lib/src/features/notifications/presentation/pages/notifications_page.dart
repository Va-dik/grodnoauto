import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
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
      listenWhen: (previous, current) => current.maybeWhen(
        ready: (page, _, _, message, selected) =>
            message != null || selected != null,
        orElse: () => false,
      ),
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
        Padding(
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
                          : 'Непрочитанных: ${page.unreadCount}',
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
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(height: 120),
                            Center(child: Text('Уведомлений пока нет.')),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () => _refresh(context),
                        child: ListView.separated(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
                          itemCount:
                              page.notifications.length +
                              (isLoadingMore ? 1 : 0),
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            if (index == page.notifications.length) {
                              return const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            final notification = page.notifications[index];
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
                        ),
                      ),
              ),
            ],
          ),
        ),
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
    final indicatorColor = switch (notification.type) {
      'red' => const Color(0xFFD3335A),
      'blue' => const Color(0xFF295EFF),
      'orange' => const Color(0xFFFF5E00),
      _ => Colors.grey,
    };
    final borderRadius = BorderRadius.circular(12);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: borderRadius,
        border: Border.all(color: const Color(0xFFEAEAEA)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: indicatorColor.withValues(alpha: 0.12),
                      child: Icon(
                        Icons.notifications_none_rounded,
                        size: 20,
                        color: indicatorColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        notification.title ?? 'Уведомление',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: notification.isRead
                              ? FontWeight.w500
                              : FontWeight.w700,
                        ),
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
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 48),
                  child: _NotificationMessage(
                    notification.message ?? '',
                    textStyle: textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 48),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 14,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _formatNotificationDate(notification.createdAt),
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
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
    return Scaffold(
      appBar: AppBar(title: const Text('Уведомление')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            notification.title ?? 'Уведомление',
            style: textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              _formatNotificationDate(notification.createdAt),
              style: textTheme.bodySmall?.copyWith(color: Colors.black54),
            ),
          ),
          if (notification.image?.trim().isNotEmpty == true) ...[
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                notification.image!.trim(),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          ],
          if (notification.message?.trim().isNotEmpty == true) ...[
            const SizedBox(height: 20),
            _NotificationMessage(
              notification.message!,
              textStyle: textTheme.bodyLarge,
            ),
          ],
          if (notification.linkUrl?.trim().isNotEmpty == true) ...[
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => const AppLinkHandler().open(
                context,
                notification.linkUrl!.trim(),
              ),
              child: const Text('Открыть'),
            ),
          ],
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

String _formatNotificationDate(String value) {
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return 'Дата неизвестна';

  return '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}.${date.year} '
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';
}

String _normalizeNotificationHtml(String value) => value.replaceAllMapped(
  RegExp(r'&lt;/?[a-zA-Z][^&]*?&gt;'),
  (match) => match.group(0)!.replaceAll('&lt;', '<').replaceAll('&gt;', '>'),
);
