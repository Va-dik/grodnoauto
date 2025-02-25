import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/bloc/navigation_bloc.dart';
import 'package:grodno_sto/src/features/profile/presentation/widgets/profile_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.points});
  final int points;

  @override
  Widget build(BuildContext context) {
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
                  backgroundColor: Color.fromARGB(255, 0, 0, 0),
                  child: Icon(
                    CupertinoIcons.person_solid,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Имя Фамилия",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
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
            ProfileButton(name: 'Профиль', onPressed: () {}),
            ProfileButton(name: 'Уведомления', onPressed: () {}),
            ProfileButton(name: 'Мои баллы', onPressed: () {}),
            ProfileButton(name: 'Гараж автомобилей', onPressed: () {}),
            ProfileButton(name: 'Мои заявки', onPressed: () {}),
            ProfileButton(name: 'Оценить ремонт автомобиля', onPressed: () {}),
            ProfileButton(name: 'Чат с технической поддержкой', onPressed: () {}),
            ProfileButton(name: 'Выйти', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
