import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  const AppConfig({required this.apiBaseUri});

  /// Resolves `API_BASE_URL`, first match wins:
  /// 1. `--dart-define=API_BASE_URL=...`
  /// 2. `.env` (call [loadEnv] first)
  /// 3. [defaultBaseUrl] for the platform.
  factory AppConfig.fromEnvironment() {
    const fromDefine = String.fromEnvironment('API_BASE_URL');
    final fromEnv = dotenv.isInitialized ? dotenv.maybeGet('API_BASE_URL')?.trim() : null;
    final url = [fromDefine, fromEnv].firstWhere((v) => v != null && v.isNotEmpty, orElse: defaultBaseUrl)!;
    return AppConfig(apiBaseUri: Uri.parse(url));
  }

  /// Where the backend lives when nothing is configured.
  static String defaultBaseUrl() {
    if (kIsWeb) return 'http://localhost:8000';
    return switch (defaultTargetPlatform) {
      // The iOS simulator shares the Mac's network, so localhost is the Mac.
      TargetPlatform.iOS => 'http://localhost:8000',
      // The Android emulator reaches the host machine through 10.0.2.2.
      TargetPlatform.android => 'http://10.0.2.2:8000',
      _ => 'http://localhost:8000',
    };
  }

  /// Loads the bundled `.env` asset. Missing or empty values fall back to defaults.
  static Future<void> loadEnv() => dotenv.load(isOptional: true);

  final Uri apiBaseUri;
}
