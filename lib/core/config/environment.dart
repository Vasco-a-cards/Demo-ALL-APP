// lib/core/config/environment.dart

class Environment {
  static const bool isDevelopment = bool.fromEnvironment(
    'DEVELOPMENT',
    defaultValue: !bool.fromEnvironment('dart.vm.product'),
  );
  
  static const bool skipEmailVerification = bool.fromEnvironment(
    'SKIP_EMAIL_VERIFICATION',
    defaultValue: isDevelopment,
  );
  
  static const bool enableDebugLogs = bool.fromEnvironment(
    'DEBUG_LOGS',
    defaultValue: isDevelopment,
  );
  
  static const String firebaseProjectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
    defaultValue: 'your-project-id',
  );
  
  static void log(String message) {
    if (enableDebugLogs) {
      print('[${DateTime.now().toIso8601String()}] $message');
    }
  }
}
