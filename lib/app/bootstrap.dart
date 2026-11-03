import 'dart:developer' as developer;

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:logging/logging.dart';
import 'package:top_dub/app/app_config.dart';
import 'package:top_dub/app/bloc_observer.dart';
import 'package:top_dub/app/di/locator.dart';

Future<void> bootstrap(Future<Widget> Function() builder, {required AppConfig config}) async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy(); // clean web URLs: /rentals instead of /#/rentals
  Logger.root.level = Level.INFO;
  Logger.root.onRecord.listen(
    (r) => developer.log(r.message, name: r.loggerName, level: r.level.value, error: r.error, stackTrace: r.stackTrace),
  );
  Bloc.observer = const AppBlocObserver();
  await setupLocator(config: config);
  runApp(await builder());
}
