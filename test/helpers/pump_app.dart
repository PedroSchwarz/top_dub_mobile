import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/l10n/app_localizations.dart';

extension PumpApp on WidgetTester {
  /// Pumps [child] inside a localized, themed app at the given window size and text scale.
  Future<void> pumpApp(
    Widget child, {
    Size size = const Size(400, 800),
    double textScale = 1,
    ThemeMode themeMode = ThemeMode.light,
    bool center = false,
  }) async {
    view.physicalSize = size;
    view.devicePixelRatio = 1;
    addTearDown(view.reset);
    await pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: themeMode,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, app) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
          child: app!,
        ),
        // Centered: tap-target guidelines skip nodes touching the screen edge.
        home: center
            ? Scaffold(
                body: Center(
                  child: SizedBox(
                    width: size.width - 40,
                    child: SingleChildScrollView(child: child),
                  ),
                ),
              )
            : child,
      ),
    );
  }
}
