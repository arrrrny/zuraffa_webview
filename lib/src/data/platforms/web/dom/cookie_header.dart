/// The `document.cookie` assignment for [cookie], or null when its
/// `expiresAt` is not an ISO-8601 date.
///
/// `HttpOnly` is never emitted: a cookie written through `document.cookie` is
/// always script-visible, so only a server response can set it.
String? cookieHeader(Map<String, Object?> cookie) {
  final name = cookie['name'] as String? ?? '';
  final value = cookie['value'] as String? ?? '';
  final path = cookie['path'] as String? ?? '/';
  final domain = cookie['domain'] as String? ?? '';
  final secure = cookie['secure'] == true ? '; Secure' : '';
  final expiresAt = cookie['expiresAt'] as String?;
  final expiresOn = expiresAt == null ? null : DateTime.tryParse(expiresAt);
  if (expiresAt != null && expiresOn == null) return null;
  final expires = expiresOn == null
      ? ''
      : '; Expires=${_cookieDate(expiresOn)}';
  return '$name=$value; Path=$path'
      '${domain.isEmpty ? '' : '; Domain=$domain'}$expires$secure';
}

/// [time] as an RFC 1123 date, the shape browsers accept for `Expires`.
///
/// An ISO-8601 value is not a cookie date: RFC 6265 §5.1.1 tokenizes on
/// `-`, `.` and `:`, finds no month in `2026-12-23T00:00:00.000Z`, discards
/// the whole attribute and keeps the cookie as a session cookie.
String _cookieDate(DateTime time) {
  const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final utc = time.toUtc();
  String two(int value) => value.toString().padLeft(2, '0');
  return '${weekdays[utc.weekday - 1]}, ${two(utc.day)} ${months[utc.month - 1]} '
      '${utc.year} ${two(utc.hour)}:${two(utc.minute)}:${two(utc.second)} GMT';
}
