import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/my_points/data/datasources/remote/bonus_program_remote_data_source.dart';
import 'package:grodno_sto/src/features/my_points/data/repositories/bonus_program_repository_impl.dart';
import 'package:grodno_sto/src/features/my_points/presentation/bloc/bonus_program_bloc.dart';
import 'package:grodno_sto/src/features/my_points/presentation/widgets/bonus_program/bonus_program_description.dart';

class MyPointsPage extends StatelessWidget {
  const MyPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bonusBalance = context.select<SmsAuthBloc, String?>(
      (bloc) => bloc.state.maybeWhen(
        authenticated: (user) => user.bonusBalance,
        orElse: () => null,
      ),
    );

    return BlocProvider(
      create: (_) => BonusProgramBloc(
        repository: BonusProgramRepositoryImpl(
          remoteDataSource: BonusProgramRemoteDataSourceImpl(
            apiClient: ApiClient(),
          ),
        ),
      )..add(const BonusProgramEvent.load()),
      child: Scaffold(
        appBar: const CustomAppBar(title: null),
        body: AdaptiveContent(
          child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Мои баллы', style: textTheme.headlineLarge),
              Row(
                spacing: 8,
                children: [
                  Flexible(
                    child: Text(
                      bonusBalance ?? '—',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.displayMedium?.copyWith(
                        color: const Color(0xFF295EFF),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      'баллов доступно\nдля списания',
                      style: textTheme.titleMedium?.copyWith(
                        height: 1.25,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              // Text(
              //   'Получите больше бонусных баллов:',
              //   style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
              // ),
              // const BonusProgramRules(),
              // Text(
              //   'История за последний месяц',
              //   style:
              //       textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              // ),
              // const OrderHistoryTable(),
              const BonusProgramDescription(),
            ],
          ),
        )),
      ),
    );
  }
}
