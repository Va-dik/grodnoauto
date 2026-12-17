class GarageDateFormatter {
  const GarageDateFormatter();

  String? format(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;

    final parsed = DateTime.tryParse(trimmed) ?? _parseDottedDate(trimmed);
    if (parsed == null) return trimmed;

    final day = parsed.day.toString().padLeft(2, '0');
    final month = parsed.month.toString().padLeft(2, '0');
    return '$day.$month.${parsed.year}';
  }

  DateTime? _parseDottedDate(String value) {
    final match = RegExp(r'^(\d{1,2})[./](\d{1,2})[./](\d{4})(?:\s*г\.?)?$')
        .firstMatch(value);
    if (match == null) return null;

    final day = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final year = int.parse(match.group(3)!);
    final date = DateTime(year, month, day);
    if (date.year != year || date.month != month || date.day != day) {
      return null;
    }
    return date;
  }
}
