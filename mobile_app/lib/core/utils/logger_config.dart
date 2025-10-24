import 'package:logger/logger.dart';

class LoggerConfig {
  static Logger? _logger;
  
  static void configure() {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        printTime: true,
      ),
    );
  }
  
  static Logger get logger {
    if (_logger == null) {
      configure();
    }
    return _logger!;
  }
  
  static void logInfo(String message) {
    logger.i(message);
  }
  
  static void logWarning(String message) {
    logger.w(message);
  }
  
  static void logError(String message, [dynamic error, StackTrace? stackTrace]) {
    logger.e(message, error: error, stackTrace: stackTrace);
  }
  
  static void logDebug(String message) {
    logger.d(message);
  }
}
