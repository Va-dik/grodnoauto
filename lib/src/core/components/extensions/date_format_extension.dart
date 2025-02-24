extension DateTimeFormatter on DateTime {
  String toNormalizedDate() {
    final String year = this.year.toString();
    final String month = this.month.toString().padLeft(2, '0');
    final String day = this.day.toString().padLeft(2, '0');

    return '$day-$month-$year';
  }
}
