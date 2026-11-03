import 'package:top_dub/app/app.dart';
import 'package:top_dub/app/app_config.dart';
import 'package:top_dub/app/bootstrap.dart';

/// Point the app at another backend by setting API_BASE_URL in `.env`, or with
/// `flutter run --dart-define=API_BASE_URL=http://192.168.1.20:8000` (which wins over `.env`).
void main() => bootstrap(() async => const App(), config: AppConfig.fromEnvironment);
