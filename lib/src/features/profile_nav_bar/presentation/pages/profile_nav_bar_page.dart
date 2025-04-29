import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/bloc/navigation_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/pages/garage_page.dart';
import 'package:grodno_sto/src/features/my_applications/presentation/pages/my_applications_page.dart';
import 'package:grodno_sto/src/features/my_points/presentation/pages/my_points_page.dart';
import 'package:grodno_sto/src/features/notifications/data/models/notification_model.dart';
import 'package:grodno_sto/src/features/notifications/presentation/pages/notifications_page.dart';
import 'package:grodno_sto/src/features/profile/presentation/pages/profile_page.dart';
import 'package:grodno_sto/src/features/profile_nav_bar/presentation/widgets/profile_nav_bar_button.dart';
import 'package:grodno_sto/src/features/request_repair_estimate/presentation/pages/request_repair_estimate_page.dart';

class ProfileNavBarPage extends StatelessWidget {
  const ProfileNavBarPage({super.key, required this.points});
  final int points;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 16,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xFF000000),
                  child: Icon(
                    CupertinoIcons.person_solid,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Имя Фамилия",
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Бонусных баллов: ",
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          TextSpan(
                            text: "$points",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: const Color.fromRGBO(22, 123, 206, 1),
                                ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            ProfileNavBarButton(
              name: 'Профиль',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              ),
            ),
            ProfileNavBarButton(
              name: 'Уведомления',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NotificationsPage(
                    notifications: [
                      NotificationModel(
                        title:
                            'Уведомление красного цвета относится к важным уведомлениям.',
                        description:
                            'Уведомление уже просмотрено, больше не требуется внимание.',
                        date: DateTime.now().toString(),
                        type: 'important',
                      ),
                      NotificationModel(
                        title: 'Синее уведомление об акции.',
                        description:
                            'Уведомление уже просмотрено, больше не требуется внимание.',
                        date: DateTime.now().toString(),
                        type: 'info',
                      ),
                      NotificationModel(
                        title:
                            'Уведомление оранжевого цвета относится к важным но не срочным задачам.',
                        description:
                            'Уведомление уже просмотрено, больше не требуется внимание.',
                        type: 'reminders',
                        date: DateTime.now().toString(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ProfileNavBarButton(
              name: 'Мои баллы',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyPointsPage(),
                ),
              ),
            ),
            ProfileNavBarButton(
              name: 'Гараж автомобилей',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GaragePage(),
                ),
              ),
            ),
            ProfileNavBarButton(
              name: 'Мои заявки',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyApplicationPage(),
                ),
              ),
            ),
            ProfileNavBarButton(
              name: 'Оценить ремонт автомобиля',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RequestRepairEstimatePage(),
                ),
              ),
            ),
            ProfileNavBarButton(
              name: 'Чат с технической поддержкой',
              onPressed: () {},
            ),
            ProfileNavBarButton(name: 'Выйти', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
