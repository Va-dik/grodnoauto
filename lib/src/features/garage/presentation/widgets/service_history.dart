import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_car_details_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/utils/garage_date_formatter.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/service_card.dart';

class ServiceHistory extends StatelessWidget {
  const ServiceHistory({super.key});

  static const _dateFormatter = GarageDateFormatter();

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<GarageCarDetailsBloc, GarageCarDetailsState>(
    builder: (context, state) => state.maybeWhen(
      loaded:
          (
            car,
            _,
            _,
            _,
            entries,
            isLoading,
            error,
            downloadingFile,
            downloadProgress,
          ) {
            if (car.vin?.trim().isNotEmpty != true) {
              return const Text(
                'Для загрузки истории не указан VIN автомобиля.',
              );
            }
            if (isLoading) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (error != null) {
              return _HistoryError(
                message: error,
                onRetry: () => context.read<GarageCarDetailsBloc>().add(
                  const GarageCarDetailsEvent.loadServiceHistory(),
                ),
              );
            }
            if (entries.isEmpty) {
              return const Text('История посещений пока недоступна.');
            }
            return Column(
              children: entries.reversed
                  .map(
                    (entry) => ServiceCard(
                      date: _dateFormatter.format(entry.date) ?? entry.date,
                      price: _formatCost(entry.cost),
                      serviceCenter: entry.serviceCenter,
                      title: entry.title,
                      hasReport: entry.file?.isNotEmpty == true,
                      isDownloading: downloadingFile == entry.file,
                      downloadProgress: downloadingFile == entry.file
                          ? downloadProgress
                          : null,
                      onDownloadPressed: entry.file?.isNotEmpty == true
                          ? downloadingFile == null
                                ? () => context.read<GarageCarDetailsBloc>().add(
                                    GarageCarDetailsEvent.downloadServiceHistoryReport(
                                      entry.file!,
                                    ),
                                  )
                                : null
                          : null,
                    ),
                  )
                  .toList(),
            );
          },
      orElse: () => const SizedBox.shrink(),
    ),
  );

  String? _formatCost(String? value) {
    final cost = value?.trim() ?? '';
    if (cost.isEmpty) return null;
    return cost.toLowerCase().contains('руб') ? cost : '$cost руб.';
  }
}

class _HistoryError extends StatelessWidget {
  const _HistoryError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(message),
      TextButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh),
        label: const Text('Повторить'),
      ),
    ],
  );
}
