import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:grodno_sto/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';
import 'package:grodno_sto/src/features/profile/presentation/bloc/profile_bloc.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key, this.onEditPressed});

  final VoidCallback? onEditPressed;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileBloc(
        profileRepository: ProfileRepositoryImpl(
          remoteDataSource: ProfileRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      )..add(const ProfileEvent.load()),
      child: _ContactInfoView(onEditPressed: onEditPressed),
    );
  }
}

class _ContactInfoView extends StatelessWidget {
  const _ContactInfoView({required this.onEditPressed});

  final VoidCallback? onEditPressed;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Контактное лицо',
        style: Theme.of(context).textTheme.titleLarge
            ?.copyWith(fontWeight: FontWeight.w400),
      ),
      BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) => state.when(
          initial: () => const LinearProgressIndicator(
            color: Colors.black,
            backgroundColor: Color.fromRGBO(243, 243, 243, 1),
          ),
          loading: () => const LinearProgressIndicator(
            color: Colors.black,
            backgroundColor: Color.fromRGBO(243, 243, 243, 1),
          ),
          error: (message) => Center(child: Text(message)),
          ready: (profile, _, _, _) =>
              _ContactText(profile: profile, onEditPressed: onEditPressed),
          phoneCodeSent: (profile, _, _, _) =>
              _ContactText(profile: profile, onEditPressed: onEditPressed),
          phoneUpdated: (profile, _, _) =>
              _ContactText(profile: profile, onEditPressed: onEditPressed),
        ),
      ),
    ],
  );
}

class _ContactText extends StatelessWidget {
  const _ContactText({required this.profile, required this.onEditPressed});

  final Profile profile;
  final VoidCallback? onEditPressed;

  @override
  Widget build(BuildContext context) {
    final name = [
      profile.firstName,
      profile.middleName,
      profile.lastName,
    ].whereType<String>().where((value) => value.trim().isNotEmpty).join(' ');
    final contact = [
      if (name.isNotEmpty) name,
      profile.phone,
    ].where((value) => value?.isNotEmpty == true).join(', ');
    return Row(
      children: [
        Expanded(
          child: Text(
            contact.isEmpty ? 'Контактные данные не указаны' : contact,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        if (onEditPressed != null)
          IconButton(
            tooltip: 'Изменить контактные данные',
            onPressed: onEditPressed,
            icon: const Icon(Icons.edit_outlined),
          ),
      ],
    );
  }
}
