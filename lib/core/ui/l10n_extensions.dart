import 'package:intl/intl.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/l10n/app_localizations.dart';

extension AppFailureMessage on AppFailure {
  String message(AppLocalizations l10n) => switch (this) {
    AppFailure.network => l10n.failureNetwork,
    AppFailure.timeout => l10n.failureTimeout,
    AppFailure.badRequest => l10n.failureBadRequest,
    AppFailure.upstream => l10n.failureUpstream,
    AppFailure.server => l10n.failureServer,
    AppFailure.unknown => l10n.failureUnknown,
  };
}

extension Formatters on AppLocalizations {
  String euros(num value) =>
      NumberFormat.simpleCurrency(locale: localeName, name: 'EUR', decimalDigits: 0).format(value);

  String kilometres(double km) => NumberFormat.decimalPatternDigits(locale: localeName, decimalDigits: 1).format(km);

  /// ISO dates become "3 Nov 2026"; anything else is shown as sent.
  String date(String raw) {
    final parsed = DateTime.tryParse(raw);
    return parsed == null ? raw : DateFormat.yMMMd(localeName).format(parsed);
  }
}
