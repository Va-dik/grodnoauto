import 'package:flutter/material.dart';

class ServiceCard extends StatelessWidget {
  final String date;
  final String? price;
  final String serviceCenter;
  final String title;
  final bool hasReport;
  final bool isDownloading;
  final double? downloadProgress;
  final VoidCallback? onDownloadPressed;

  const ServiceCard({
    super.key,
    required this.date,
    required this.price,
    required this.serviceCenter,
    required this.title,
    required this.hasReport,
    this.isDownloading = false,
    this.downloadProgress,
    this.onDownloadPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: const Color(0xFFF4F4F4),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
                if (price != null)
                  Text(
                    price!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              serviceCenter,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (title.trim().isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                'Причина обращения:',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(title),
            ],
            if (hasReport) ...[
              const SizedBox(height: 8),
              if (isDownloading)
                _DownloadProgress(progress: downloadProgress)
              else
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    disabledBackgroundColor: Colors.black,
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: onDownloadPressed,
                  child: Text(
                    'Скачать отчёт',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(color: const Color(0xFFFFFFFF)),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DownloadProgress extends StatelessWidget {
  const _DownloadProgress({required this.progress});

  final double? progress;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colors.black,
      borderRadius: BorderRadius.circular(8),
    ),
    padding: const EdgeInsets.all(12),
    child: Column(
      children: [
        Text(
          progress == null
              ? 'Скачивание отчёта…'
              : 'Скачивание отчёта: ${(progress! * 100).round()}%',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: Colors.white),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.white24,
          color: Colors.white,
        ),
      ],
    ),
  );
}
