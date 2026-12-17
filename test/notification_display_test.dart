import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification.dart'
    as notification_entity;
import 'package:grodno_sto/src/features/notifications/domain/entities/notification_page.dart';
import 'package:grodno_sto/src/features/notifications/domain/repositories/notification_repository.dart';
import 'package:grodno_sto/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:grodno_sto/src/features/notifications/presentation/pages/notifications_page.dart';

void main() {
  testWidgets('renders notification cards with the shared light-gray style', (
    tester,
  ) async {
    const notification = notification_entity.Notification(
      id: 2,
      title: 'Важное уведомление',
      message: '<p>Текст уведомления</p>',
      type: 'blue',
      isRead: false,
      createdAt: '2026-01-15T07:55:47',
    );
    final bloc = NotificationsBloc(
      repository: _FakeNotificationRepository(notification),
    )..add(const NotificationsEvent.load());
    addTearDown(bloc.close);

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: bloc,
          child: const Scaffold(body: NotificationsContent()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Важное уведомление'), findsOneWidget);
    expect(find.text('15.01.2026 07:55'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color ==
                const Color(0xFFF4F4F4),
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is ListView &&
            widget.padding == EdgeInsets.fromLTRB(0, 8, 0, 24),
      ),
      findsOneWidget,
    );
    final menu = tester.widget<PopupMenuButton<String>>(
      find.byType(PopupMenuButton<String>),
    );
    expect(menu.color, const Color(0xFFF4F4F4));
    expect(menu.constraints, const BoxConstraints(minWidth: 80, maxWidth: 220));
  });

  testWidgets('renders notification HTML and formats its date', (tester) async {
    const notification = notification_entity.Notification(
      id: 1,
      title: 'НОВИНКА В ШОУРУМЕ',
      message: '<p>Самый доступный электрокар в РБ</p>',
      type: 'orange',
      isRead: false,
      createdAt: '2026-01-15T07:55:47',
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: NotificationDetailsPage(notification: notification),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(HtmlWidget), findsOneWidget);
    final renderedText = tester
        .widgetList<RichText>(find.byType(RichText))
        .map((widget) => widget.text.toPlainText())
        .join();
    expect(renderedText, contains('Самый доступный электрокар в РБ'));
    expect(find.text('15.01.2026 07:55'), findsOneWidget);
    expect(renderedText, isNot(contains('<p>')));
  });
}

final class _FakeNotificationRepository implements NotificationRepository {
  _FakeNotificationRepository(this.notification);

  final notification_entity.Notification notification;

  @override
  Future<Result<bool>> deleteAllNotifications() async =>
      const Result.success(data: true);

  @override
  Future<Result<bool>> deleteNotification({required int id}) async =>
      const Result.success(data: true);

  @override
  Future<Result<notification_entity.Notification>> getNotification({
    required int id,
  }) async => Result.success(data: notification);

  @override
  Future<Result<NotificationPage>> getNotifications({
    required int page,
    required int perPage,
  }) async => Result.success(
    data: NotificationPage(
      notifications: [notification],
      currentPage: 1,
      lastPage: 1,
      unreadCount: notification.isRead ? 0 : 1,
    ),
  );

  @override
  Future<Result<bool>> markAllNotificationsRead() async =>
      const Result.success(data: true);

  @override
  Future<Result<bool>> markNotificationRead({required int id}) async =>
      const Result.success(data: true);
}
