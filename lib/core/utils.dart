class Formatter {
  static String formatPhoneNumber(String raw) {
    return raw.replaceAllMapped(RegExp(r'(\d{3})(\d{3})(\d+)'), (match) {
      return '(${match[1]}) ${match[2]}-${match[3]}';
    });
  }

  static String formatDateTime(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
