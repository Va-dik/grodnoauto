import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/pages/%D1%81ommon_details_page/common_details_page.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/notifications/data/models/notification_model.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key, required this.notifications});

  final List<NotificationModel> notifications;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Уведомления',
              style: textTheme.headlineLarge,
            ),
            const SizedBox(height: 24),
            Text(
              'У вас нет новых уведомлений.',
              style: textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 32),
            ...notifications.map((notification) => Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: NotificationTile(notification: notification),
                )),
          ],
        ),
      ),
    );
  }
}

class NotificationTile extends StatefulWidget {
  NotificationModel notification;

  NotificationTile({super.key, required this.notification});

  @override
  State<NotificationTile> createState() => _NotificationTileState();
}

class _NotificationTileState extends State<NotificationTile> {
  Color get _indicatorColor {
    switch (widget.notification.type) {
      case 'important':
        return const Color(0xFFD3335A);
      case 'info':
        return const Color(0xFF295EFF);
      case 'reminders':
        return const Color(0xFFFF5E00);
      default:
        return const Color(0xFFFFFFFF);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CupertinoButton(
      padding: const EdgeInsets.all(0),
      sizeStyle: CupertinoButtonSize.small,
      minSize: 0,
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommonDetailsPage(
              data: widget.notification,
            ),
          ),
        );

        widget.notification = widget.notification.copyWith(wasReaded: true);
        setState(() {});
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: _indicatorColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              widget.notification.title,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: widget.notification.wasReaded
                    ? FontWeight.w400
                    : FontWeight.w700,
                color: const Color(0xFF000000),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
