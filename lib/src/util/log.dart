enum _LogLevel { verbose, debug, info, warning, error }

(String, String) _getLevel(_LogLevel level) {
  return switch (level) {
    _LogLevel.verbose => ('📚', 'V'),
    _LogLevel.debug => ('🐛', 'D'),
    _LogLevel.info => ('ℹ️', 'I'),
    _LogLevel.warning => ('⚠️', 'W'),
    _LogLevel.error => ('⛔️', 'E'),
  };
}

void _log(_LogLevel level, String message, String? tag) {
  final (emoji, letter) = _getLevel(level);
  final timestamp = DateTime.now().toIso8601String();
  String output = '$emoji [$letter] $timestamp';
  if (tag != null && tag.trim().isNotEmpty) {
    output += ' [$tag]: ';
  } else {
    output += ': ';
  }
  output += message;

  print(output);
}

mixin Loggable {
  void v(String message) {
    logV(message, runtimeType.toString());
  }

  void d(String message) {
    logD(message, runtimeType.toString());
  }

  void i(String message) {
    logI(message, runtimeType.toString());
  }

  void w(String message) {
    logW(message, runtimeType.toString());
  }

  void e(String message) {
    logE(message, runtimeType.toString());
  }
}

void logV(String message, [String? tag]) {
  _log(_LogLevel.verbose, message, tag);
}

void logD(String message, [String? tag]) {
  _log(_LogLevel.debug, message, tag);
}

void logI(String message, [String? tag]) {
  _log(_LogLevel.info, message, tag);
}

void logW(String message, [String? tag]) {
  _log(_LogLevel.warning, message, tag);
}

void logE(String message, [String? tag]) {
  _log(_LogLevel.error, message, tag);
}
