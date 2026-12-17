class ServiceHistoryEntry {
  const ServiceHistoryEntry({
    required this.date,
    required this.serviceCenter,
    required this.title,
    required this.file,
    required this.cost,
  });

  final String date;
  final String serviceCenter;
  final String title;
  final String? file;
  final String? cost;
}
