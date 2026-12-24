import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:image_picker/image_picker.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/change_phone/presentation/pages/change_phone_page.dart';
import 'package:grodno_sto/src/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:grodno_sto/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_change_input.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_consent.dart';
import 'package:grodno_sto/src/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/notifications/push/push_notification_service.dart';

part '../widgets/_custom_checkbox_row.dart';
part '../widgets/_laveled_value_row.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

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
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatefulWidget {
  const _ProfileView();

  @override
  State<_ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<_ProfileView> {
  Future<void> _pickProfilePhoto() async {
    final result = await ImagePicker().pickImage(source: ImageSource.gallery);

    final path = result?.path;
    if (path == null || !mounted) return;
    // CachedNetworkImage кэширует по URL, а адрес аватара после загрузки
    // нового фото может остаться прежним — без сброса кэша приложение
    // показало бы старое фото. Сбрасываем текущий аватар до загрузки:
    // если загрузка упадёт, картинка просто скачается заново.
    final currentAvatarUrl = _resolveAvatarUrl(
      context.read<ProfileBloc>().state.maybeWhen(
        ready: (profile, _, _, _) => profile.imageUrl,
        phoneCodeSent: (profile, _, _, _) => profile.imageUrl,
        phoneUpdated: (profile, _, _) => profile.imageUrl,
        orElse: () => null,
      ),
    );
    if (currentAvatarUrl != null) {
      await CachedNetworkImage.evictFromCache(currentAvatarUrl);
    }
    if (mounted) {
      context.read<ProfileBloc>().add(ProfileEvent.uploadAvatar(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listenWhen: (previous, current) => current.maybeWhen(
        ready: (_, _, _, message) => message != null,
        phoneUpdated: (_, _, _) => true,
        orElse: () => false,
      ),
      listener: (context, state) {
        final message = state.maybeWhen(
          ready: (_, _, _, message) => message,
          phoneUpdated: (_, _, message) => message,
          orElse: () => null,
        );
        if (message != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(AppSnackBar.custom(message: message));
        }
      },
      builder: (context, state) => state.when(
        initial: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (message) => Scaffold(
          appBar: const CustomAppBar(title: null),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.read<ProfileBloc>().add(
                      const ProfileEvent.load(),
                    ),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Повторить'),
                  ),
                ],
              ),
            ),
          ),
        ),
        ready: (profile, counts, isBusy, message) => _ProfileContent(
          profile: profile,
          counts: counts,
          isBusy: isBusy,
          onPickPhoto: _pickProfilePhoto,
        ),
        phoneCodeSent: (profile, counts, _, _) => _ProfileContent(
          profile: profile,
          counts: counts,
          isBusy: false,
          onPickPhoto: _pickProfilePhoto,
        ),
        phoneUpdated: (profile, counts, _) => _ProfileContent(
          profile: profile,
          counts: counts,
          isBusy: false,
          onPickPhoto: _pickProfilePhoto,
        ),
      ),
    );
  }
}

/// Содержимое экрана профиля. Stateful только ради спиннера удаления
/// профиля; всё остальное приходит параметрами.
class _ProfileContent extends StatefulWidget {
  const _ProfileContent({
    required this.profile,
    required this.counts,
    required this.isBusy,
    required this.onPickPhoto,
  });

  final Profile profile;
  final ProfileCounts counts;
  final bool isBusy;
  final VoidCallback onPickPhoto;

  @override
  State<_ProfileContent> createState() => _ProfileContentState();
}

class _ProfileContentState extends State<_ProfileContent> {
  bool _isDeletingProfile = false;

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final counts = widget.counts;
    final isBusy = widget.isBusy;
    final textTheme = Theme.of(context).textTheme;
    const horizontalPadding = EdgeInsets.symmetric(horizontal: 16);
    final name = [
      profile.firstName,
      profile.lastName,
      profile.middleName,
    ].where((part) => part?.trim().isNotEmpty == true).join(' ');
    final avatarUrl = _resolveAvatarUrl(profile.imageUrl);

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: Stack(
        children: [
          AdaptiveContent(
            child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 16),
                  child: Text('Профиль', style: textTheme.headlineLarge),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    'Заявок: ${counts.tickets} · Автомобилей: ${counts.cars}',
                    style: textTheme.bodyMedium,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 16),
                  padding: const EdgeInsets.all(16),
                  color: const Color(0xFFF4F4F4),
                  child: Column(
                    children: [
                      _ProfileAvatar(
                        avatarUrl: avatarUrl,
                        onTap: isBusy ? null : widget.onPickPhoto,
                      ),
                      const SizedBox(height: 8),
                      Text('изменить', style: textTheme.titleLarge),
                    ],
                  ),
                ),
                Padding(
                  padding: horizontalPadding.copyWith(top: 16),
                  child: Column(
                    children: [
                      _LabeledValueRow(
                        label: 'Ваше имя:',
                        value: name.isEmpty ? 'Не указано' : name,
                        action: IconButton(
                          tooltip: 'Изменить имя',
                          onPressed: isBusy
                              ? null
                              : () => _editName(context, profile),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      ),
                      _LabeledValueRow(
                        label: 'Телефон:',
                        value: profile.phone ?? 'Не указан',
                        action: IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Изменить телефон',
                          onPressed: isBusy
                              ? null
                              : () => Navigator.push<void>(
                                  context,
                                  MaterialPageRoute<void>(
                                    builder: (_) => BlocProvider.value(
                                      value: context.read<ProfileBloc>(),
                                      child: const ChangePhonePage(),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      _LabeledValueRow(
                        label: 'Почта:',
                        value: profile.email ?? 'Не указана',
                        action: IconButton(
                          tooltip: 'Изменить почту',
                          onPressed: isBusy
                              ? null
                              : () => _editEmail(context, profile.email),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _CustomCheckboxRow(
                      value: profile.consent1,
                      onChanged: isBusy
                          ? null
                          : (value) => _updateConsent(
                              context,
                              ProfileConsent.consent1,
                              value,
                            ),
                      text: 'Получать рассылку о важных изменениях на сайте.',
                    ),
                    const SizedBox(height: 24),
                    _CustomCheckboxRow(
                      value: profile.consent2,
                      onChanged: isBusy
                          ? null
                          : (value) => _updateConsent(
                              context,
                              ProfileConsent.consent2,
                              value,
                            ),
                      text: 'Я даю своё согласие ',
                      highlightedText: 'ООО «ГродноАвтоСервис» ',
                      remainingText: 'на обработку моих персональных данных для создания, администрирования аккаунта и формирования базы с предоставлением.',
                    ),
                    const SizedBox(height: 24),
                    _CustomCheckboxRow(
                      value: profile.consent3,
                      onChanged: isBusy
                          ? null
                          : (value) => _updateConsent(
                              context,
                              ProfileConsent.consent3,
                              value,
                            ),
                      text: 'Мне разъяснены ',
                      highlightedText: 'Порядок обработки персональных данных ',
                      remainingText: 'посредством название сайта, права, связанные с обработкой персональных данных, механизм их реализации, а также последствия дачи мной согласия или отказа в даче такого.',
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Padding(
                  padding: horizontalPadding,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      // Как на сайте: подтверждение необратимости и
                      // мгновенное удаление через живой API-метод.
                      onPressed: isBusy || _isDeletingProfile
                          ? null
                          : () => _confirmDeleteProfile(context),
                      child: Text(
                        'Удалить профиль',
                        style: textTheme.titleLarge?.copyWith(
                          color: Colors.red,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          )),
          if (isBusy || _isDeletingProfile)
            const ColoredBox(
              color: Color(0x33000000),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Future<void> _editName(BuildContext context, Profile profile) async {
    final values = await showDialog<(String, String, String?)>(
      context: context,
      builder: (_) => _EditNameDialog(profile: profile),
    );
    if (values == null || !context.mounted) return;
    context.read<ProfileBloc>().add(
      ProfileEvent.changeProfile(
        ProfileChangeInput.name(
          firstName: values.$1,
          lastName: values.$2,
          middleName: values.$3,
        ),
      ),
    );
  }

  Future<void> _editEmail(BuildContext context, String? currentEmail) async {
    final email = await showDialog<String>(
      context: context,
      builder: (_) => _EditEmailDialog(email: currentEmail),
    );
    if (email == null || !context.mounted) return;
    context.read<ProfileBloc>().add(
      ProfileEvent.changeProfile(ProfileChangeInput.email(email: email)),
    );
  }

  void _updateConsent(
    BuildContext context,
    ProfileConsent consent,
    bool? value,
  ) {
    if (value == null) return;
    context.read<ProfileBloc>().add(ProfileEvent.updateConsent(consent, value));
  }

  Future<void> _confirmDeleteProfile(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Удалить профиль?'),
        content: const Text(
          'Действие необратимо: аккаунт будет удалён без возможности '
          'восстановления.',
        ),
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
    if (shouldDelete != true || !context.mounted) return;

    // Bloc захватываем до await: выход после удаления должен выполниться,
    // даже если виджет к тому моменту размонтируется.
    final authBloc = context.read<SmsAuthBloc>();
    setState(() => _isDeletingProfile = true);
    try {
      // Push-токен отвязываем, пока аккаунт и JWT ещё живы: после
      // удаления профиля сделать это уже нельзя.
      await PushNotificationService.instance.unregisterToken();
      final response = await ApiClient().request(
        endpoint: '${ApiUrlsConstant.auth}${ApiUrlsConstant.deleteProfile}',
        method: HttpMethodsEnum.post,
        requiresAuth: true,
      );
      final data = response.data;
      final isSuccess = data is Map && data['success'] == true;
      if (!isSuccess) {
        final message = data is Map ? data['message']?.toString() : null;
        throw Exception(message ?? 'Сервер не подтвердил удаление профиля.');
      }
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(AppSnackBar.custom(message: 'Профиль успешно удалён.'));
      }
      // Серверный logout уже удалённого пользователя не делаем: он ушёл
      // бы в 401/refresh и держал UI в loading. Локальной очистки в API
      // репозитория нет, поэтому удаляем токен напрямую и гарантированно
      // уводим состояние из authenticated, даже если виджет размонтирован.
      try {
        await UserJwtTokenStorageImpl().deleteJwtToken();
      } catch (_) {
        // Состояние всё равно уводим в гостя ниже; мёртвый токен добьёт
        // ближайший 401/refresh при следующем checkAuth.
      } finally {
        // checkAuth без токена гарантированно уходит в guest и не мигает
        // loading поверх авторизованного UI.
        authBloc.add(const SmsAuthEvent.checkAuth());
      }
    } catch (error) {
      // Удаление не состоялось, пользователь остаётся в аккаунте:
      // возвращаем привязку push-токена, снятую перед запросом.
      // При 401/403 сессия мертва — перепривязывать некого.
      final statusCode = error is DioException
          ? error.response?.statusCode
          : null;
      if (statusCode != 401 && statusCode != 403) {
        unawaited(PushNotificationService.instance.syncToken());
      } else {
        // Сессия мертва/аккаунт мог уже удалиться: примиряем состояние,
        // чтобы UI не остался «авторизованным» без живого аккаунта.
        authBloc.add(const SmsAuthEvent.checkAuth());
      }
      if (!context.mounted) return;
      String? serverMessage;
      if (error is DioException) {
        final responseData = error.response?.data;
        final message = responseData is Map ? responseData['message'] : null;
        serverMessage = message?.toString();
      } else if (error is Exception) {
        serverMessage = error.toString().replaceFirst('Exception: ', '');
      }
      // Сырой message сервера пользователю не отдаём: только короткий
      // русский текст без следов исключений, как в auth-репозитории.
      final userMessage =
          serverMessage != null &&
              serverMessage.length <= 200 &&
              RegExp(r'[а-яА-ЯёЁ]').hasMatch(serverMessage) &&
              !serverMessage.toLowerCase().contains('exception')
          ? serverMessage
          : null;
      ScaffoldMessenger.of(context).showSnackBar(
        AppSnackBar.custom(
          message: userMessage == null
              ? 'Не удалось удалить профиль. Попробуйте ещё раз.'
              : 'Не удалось удалить профиль: $userMessage',
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isDeletingProfile = false);
      }
    }
  }

}

String? _resolveAvatarUrl(String? value) {
  final path = value?.trim();
  if (path == null || path.isEmpty) return null;
  final uri = Uri.tryParse(path);
  if (uri == null) return null;
  if (uri.hasScheme) return path;
  final apiUri = Uri.parse(ApiUrlsConstant.baseApiUrl);
  final siteRoot = apiUri.resolve('/');
  return siteRoot.resolveUri(uri).toString();
}

/// Фото профиля. CachedNetworkImage здесь к месту: аватар показывается
/// на двух экранах (профиль и меню профиля), дисковый кэш по URL избавляет
/// от повторной загрузки при каждом заходе. Обратная сторона — при замене
/// фото по тому же URL кэш сбрасывается вручную в _pickProfilePhoto.
class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.avatarUrl, required this.onTap});

  final String? avatarUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: ClipOval(
      child: SizedBox(
        width: 110,
        height: 110,
        child: avatarUrl == null
            ? const _DefaultProfileAvatar()
            : CachedNetworkImage(
                imageUrl: avatarUrl!,
                fit: BoxFit.cover,
                placeholder: (_, _) => const _DefaultProfileAvatar(),
                errorWidget: (_, _, _) => const _DefaultProfileAvatar(),
              ),
      ),
    ),
  );
}

class _DefaultProfileAvatar extends StatelessWidget {
  const _DefaultProfileAvatar();

  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: Colors.black,
    child: Icon(Icons.person, size: 80, color: Colors.white),
  );
}

class _EditNameDialog extends StatefulWidget {
  const _EditNameDialog({required this.profile});

  final Profile profile;

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _firstName = TextEditingController(
    text: widget.profile.firstName ?? '',
  );
  late final _lastName = TextEditingController(
    text: widget.profile.lastName ?? '',
  );
  late final _middleName = TextEditingController(
    text: widget.profile.middleName ?? '',
  );

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _middleName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Изменить имя'),
    content: Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: _firstName,
            decoration: const InputDecoration(labelText: 'Имя'),
            validator: _requiredValue,
          ),
          TextFormField(
            controller: _lastName,
            decoration: const InputDecoration(labelText: 'Фамилия'),
            validator: _requiredValue,
          ),
          TextFormField(
            controller: _middleName,
            decoration: const InputDecoration(labelText: 'Отчество'),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        style: DialogActionButtonStyle.secondaryText,
        child: const Text('Отмена'),
      ),
      FilledButton(
        style: DialogActionButtonStyle.primaryFilled,
        onPressed: () {
          if (!_formKey.currentState!.validate()) return;
          final middleName = _middleName.text.trim();
          Navigator.pop(context, (
            _firstName.text.trim(),
            _lastName.text.trim(),
            middleName.isEmpty ? null : middleName,
          ));
        },
        child: const Text('Сохранить'),
      ),
    ],
  );

  String? _requiredValue(String? value) =>
      value == null || value.trim().isEmpty ? 'Обязательное поле' : null;
}

class _EditEmailDialog extends StatefulWidget {
  const _EditEmailDialog({this.email});

  final String? email;

  @override
  State<_EditEmailDialog> createState() => _EditEmailDialogState();
}

class _EditEmailDialogState extends State<_EditEmailDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _emailController = TextEditingController(text: widget.email ?? '');

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Изменить почту'),
    content: Form(
      key: _formKey,
      child: TextFormField(
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(labelText: 'Почта'),
        validator: (value) {
          final text = value?.trim() ?? '';
          if (text.isEmpty || !text.contains('@') || !text.contains('.')) {
            return 'Введите корректный адрес почты';
          }
          return null;
        },
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        style: DialogActionButtonStyle.secondaryText,
        child: const Text('Отмена'),
      ),
      FilledButton(
        style: DialogActionButtonStyle.primaryFilled,
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.pop(context, _emailController.text.trim());
          }
        },
        child: const Text('Сохранить'),
      ),
    ],
  );
}
