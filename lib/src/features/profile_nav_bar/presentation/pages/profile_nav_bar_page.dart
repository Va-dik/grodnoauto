import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/pages/garage_page.dart';
// import 'package:grodno_sto/src/features/my_applications/presentation/pages/my_applications_page.dart'; // заявки скрыты
import 'package:grodno_sto/src/features/my_points/presentation/pages/my_points_page.dart';
import 'package:grodno_sto/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:grodno_sto/src/features/notifications/presentation/pages/notifications_page.dart';
// import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart'; // заявки скрыты
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:grodno_sto/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:grodno_sto/src/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:grodno_sto/src/features/profile/presentation/pages/profile_page.dart';
import 'package:grodno_sto/src/features/profile_nav_bar/presentation/widgets/profile_nav_bar_button.dart';
import 'package:grodno_sto/src/features/realtime/presentation/bloc/profile_counters_cubit.dart';
import 'package:grodno_sto/src/features/request_repair_estimate/presentation/pages/request_repair_estimate_page.dart';

class ProfileNavBarPage extends StatelessWidget {
  const ProfileNavBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Профиль',
        message: 'Войдите или зарегистрируйтесь, чтобы открыть профиль.',
      );
    }

    return BlocProvider(
      create: (_) => ProfileBloc(
        profileRepository: ProfileRepositoryImpl(
          remoteDataSource: ProfileRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      )..add(const ProfileEvent.load()),
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          final profileName = state.when(
            initial: () => null,
            loading: () => null,
            error: (_) => null,
            ready: (profile, _, _, _) =>
                _formatName(profile.firstName, profile.lastName),
            phoneCodeSent: (profile, _, _, _) =>
                _formatName(profile.firstName, profile.lastName),
            phoneUpdated: (profile, _, _) =>
                _formatName(profile.firstName, profile.lastName),
          );
          final avatarUrl = state.maybeWhen(
            ready: (profile, _, _, _) => _avatarUrl(profile.imageUrl),
            phoneCodeSent: (profile, _, _, _) => _avatarUrl(profile.imageUrl),
            phoneUpdated: (profile, _, _) => _avatarUrl(profile.imageUrl),
            orElse: () => null,
          );
          final errorMessage = state.maybeWhen(
            error: (message) => message,
            orElse: () => null,
          );
          final bonusBalance = context.select<SmsAuthBloc, String?>(
            (bloc) => bloc.state.maybeWhen(
              authenticated: (user) {
                final balance = user.bonusBalance?.trim();
                return balance == null || balance.isEmpty ? null : balance;
              },
              orElse: () => null,
            ),
          );
          final textTheme = Theme.of(context).textTheme;
          final isTablet = AdaptiveLayout.isTablet(context);
          return Padding(
            // На планшете сверху и по бокам просторнее, как на
            // телефоне: там отступ даёт Dynamic Island, здесь его нет.
            padding: EdgeInsets.fromLTRB(
              isTablet ? 24 : 16,
              isTablet ? 40 : 0,
              isTablet ? 24 : 16,
              0,
            ), 
            child: AdaptiveContent(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 16,
                    children: [
                      _ProfileAvatar(imageUrl: avatarUrl),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profileName ??
                                  (errorMessage == null
                                      ? 'Загрузка...'
                                      : 'Не удалось загрузить'),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          // Реальный баланс из профиля пользователя
                          // (bonus_balance), тот же источник, что и
                          // экран «Мои баллы». Нет данных — строку не
                          // показываем, значение не выдумываем.
                          if (bonusBalance != null)
                            RichText(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Бонусных баллов: ',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                  TextSpan(
                                    text: bonusBalance,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: const Color.fromRGBO(
                                            22,
                                            123,
                                            206,
                                            1,
                                          ),
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          Expanded(child: Text(errorMessage)),
                          TextButton(
                            onPressed: () => context.read<ProfileBloc>().add(
                              const ProfileEvent.load(),
                            ),
                            child: const Text('Повторить'),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(height: isTablet ? 36 : 24),
                  ProfileNavigatiomButton(
                    name: 'Профиль', 
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    ),
                  ),
                  ProfileNavigatiomButton(
                    name: 'Уведомления',
                    count: context.select<ProfileCountersCubit, int>(
                      (cubit) => cubit.state.notificationsCount,
                    ),
                    onPressed: () {
                      final bloc = context.read<NotificationsBloc>();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: bloc,
                            child: const NotificationsView(),
                          ),
                        ),
                      );
                    },
                  ),
                  ProfileNavigatiomButton(
                    name: 'Мои баллы',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyPointsPage(),
                      ),
                    ),
                  ),
                  ProfileNavigatiomButton(
                    name: 'Гараж автомобилей',
                    count: context.select<GarageBloc, int>(
                      (bloc) => bloc.state.maybeWhen(
                        loaded: (cars) => cars.length,
                        orElse: () => 0,
                      ),
                    ),
                    onPressed: () {
                      final bloc = context.read<GarageBloc>();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: bloc,
                            child: const GarageView(),
                          ),
                        ),
                      );
                    },
                  ),
                  // «Мои заявки» временно скрыты (2026-12-19), как и
                  // вкладка «Заявки» в нижней навигации.
                  // ProfileNavigatiomButton(
                  //   name: 'Мои заявки',
                  //   // Непрочитанные ответы админа, а не общее число заявок.
                  //   count: context.select<ProfileCountersCubit, int>(
                  //     (cubit) => cubit.state.ticketsCount,
                  //   ),
                  //   onPressed: () {
                  //     final bloc = context.read<OrdersBloc>();
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (_) => BlocProvider.value(
                  //           value: bloc,
                  //           child: const MyApplicationsView(),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // ),
                  ProfileNavigatiomButton(
                    name: 'Оценить ремонт автомобиля',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RequestRepairEstimatePage(),
                      ),
                    ),
                  ),
                  // ProfileNavBarButton(
                  //   name: 'Чат с технической поддержкой',
                  //   onPressed: () {},
                  // ),
                  ProfileNavigatiomButton(
                    name: 'Выйти',
                    onPressed: () => _confirmSignOut(context),
                  ),
                ],
              ),
            )),
          );
        },
      ),
    );
  }

  String _formatName(String? firstName, String? lastName) {
    final name = [firstName, lastName]
        .whereType<String>()
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .join(' ');
    return name.isEmpty ? 'Имя не указано' : name;
  }

  String? _avatarUrl(String? value) {
    final path = value?.trim();
    if (path == null || path.isEmpty) return null;
    final uri = Uri.tryParse(path);
    if (uri == null) return null;
    if (uri.hasScheme) return path;
    final apiUri = Uri.parse(ApiUrlsConstant.baseApiUrl);
    return apiUri.resolve('/').resolveUri(uri).toString();
  }

  Future<void> _confirmSignOut(BuildContext context) async {
    final shouldSignOut = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Выйти из аккаунта?'),
        content: const Text('Вы сможете войти снова в любое время.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            style: DialogActionButtonStyle.secondaryText,
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: DialogActionButtonStyle.primaryFilled,
            child: const Text('Выйти'),
          ),
        ],
      ),
    );
    if (shouldSignOut != true || !context.mounted) return;
    context.read<SmsAuthBloc>().add(const SmsAuthEvent.logout());
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) => ClipOval(
    child: SizedBox(
      width: 80,
      height: 80,
      child: imageUrl == null
          ? const _DefaultProfileAvatar()
          // Тот же дисковый кэш, что на экране профиля: аватар не
          // перекачивается при каждом заходе в меню.
          : CachedNetworkImage(
              imageUrl: imageUrl!,
              fit: BoxFit.cover,
              placeholder: (_, _) => const _DefaultProfileAvatar(),
              errorWidget: (_, _, _) => const _DefaultProfileAvatar(),
            ),
    ),
  );
}

class _DefaultProfileAvatar extends StatelessWidget {
  const _DefaultProfileAvatar();

  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: Color(0xFF000000),
    child: Icon(CupertinoIcons.person_solid, size: 60, color: Colors.white),
  );
}
