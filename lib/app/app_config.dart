import 'package:flutter/foundation.dart';

class AppConfig {
  const AppConfig({required this.apiBaseUri});

  /// Reads `API_BASE_URL` from `--dart-define`. Without it, the Android emulator
  /// uses 10.0.2.2 (the host machine) and everything else uses localhost.
  factory AppConfig.fromEnvironment() {
    const fromDefine = String.fromEnvironment('API_BASE_URL');
    final fallback = !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? 'http://10.0.2.2:8000'
        : 'http://localhost:8000';
    return AppConfig(apiBaseUri: Uri.parse(fromDefine.isEmpty ? fallback : fromDefine));
  }

  final Uri apiBaseUri;
}
