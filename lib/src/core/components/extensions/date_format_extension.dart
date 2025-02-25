extension DateTimeFormatter on DateTime {
  String toNormalizedDate() {
    final String year = this.year.toString();
    final String month = this.month.toString().padLeft(2, '0');
    final String day = this.day.toString().padLeft(2, '0');

    return '$day-$month-$year';
  }
}

extension DateTimeX on String {
  String toNormalizedDateFormat() {
    final dt = DateTime.parse(this);
    return "${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}";
  }
}
