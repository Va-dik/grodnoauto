import 'dart:convert';

abstract final class AuthResponseDiagnostics {
  static String summarize(Object? value) {
    final encoded = jsonEncode(_sanitize(value));
    return encoded.length <= 2000 ? encoded : '${encoded.substring(0, 2000)}...';
  }

  static Object? _sanitize(Object? value, {String? key}) {
    final normalizedKey = key?.toLowerCase().replaceAll('-', '_');
    if (normalizedKey != null &&
        (normalizedKey.contains('token') ||
            normalizedKey.contains('authorization') ||
            normalizedKey.contains('password') ||
            normalizedKey == 'code' ||
            normalizedKey.contains('phone') ||
            normalizedKey.contains('email')) &&
        normalizedKey != 'token_type') {
      return '<redacted${value is String ? ', length: ${value.length}' : ''}>';
    }

    if (value is Map) {
      return value.map(
        (entryKey, entryValue) => MapEntry(
          entryKey.toString(),
          _sanitize(entryValue, key: entryKey.toString()),
        ),
      );
    }
    if (value is List) {
      return {
        'type': 'list',
        'length': value.length,
        if (value.isNotEmpty) 'firstItem': _sanitize(value.first),
      };
    }
    if (normalizedKey == 'message' || normalizedKey == 'error') {
      if (value is String) {
        return value.length <= 256 ? value : '${value.substring(0, 256)}...';
      }
    }
    if (normalizedKey == 'status' ||
        normalizedKey == 'success' ||
        normalizedKey == 'expires_in' ||
        normalizedKey == 'token_type') {
      return value;
    }
    if (value == null || value is num || value is bool) return value;
    if (value is String) return '<string, length: ${value.length}>';
    return '<${value.runtimeType}>';
  }
}
