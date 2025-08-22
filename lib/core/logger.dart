class Logger {
  static void log(String tag, String message) {
    final timestamp = DateTime.now().toIso8601String();
    // ignore: avoid_print
    print('[$timestamp][$tag] $message');
  }

  static void error(String tag, Object error, [StackTrace? stackTrace]) {
    final timestamp = DateTime.now().toIso8601String();
    // ignore: avoid_print
    print('[$timestamp][ERROR][$tag] $error');
    if (stackTrace != null) {
      // ignore: avoid_print
      print(stackTrace);
    }
  }
}
