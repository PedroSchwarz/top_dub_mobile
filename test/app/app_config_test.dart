import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/app/app_config.dart';

void main() {
  tearDown(dotenv.clean);

  test('reads API_BASE_URL from .env', () {
    dotenv.loadFromString(envString: 'API_BASE_URL=http://192.168.1.20:8000');
    expect(AppConfig.fromEnvironment().apiBaseUri, Uri.parse('http://192.168.1.20:8000'));
  });

  test('an empty value falls back to the platform default', () {
    dotenv.loadFromString(envString: 'API_BASE_URL=');
    expect(AppConfig.fromEnvironment().apiBaseUri.port, 8000);
  });

  test('works when .env was never loaded', () {
    expect(AppConfig.fromEnvironment().apiBaseUri.port, 8000);
  });

  test('iOS simulator defaults to localhost', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    dotenv.loadFromString(envString: 'API_BASE_URL=');
    expect(AppConfig.fromEnvironment().apiBaseUri, Uri.parse('http://localhost:8000'));
  });

  test('Android emulator defaults to the host alias', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    expect(AppConfig.fromEnvironment().apiBaseUri, Uri.parse('http://10.0.2.2:8000'));
  });
}
