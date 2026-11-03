import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/l10n/app_localizations.dart';

extension NewsScopeLabel on NewsScope {
  String label(AppLocalizations l10n) => switch (this) {
    NewsScope.ireland => l10n.newsScopeIreland,
    NewsScope.dublin => l10n.newsScopeDublin,
  };
}

/// Publisher names for backend feed keys. Not translated.
String publisherName(String key) =>
    const {
      'rte': 'RTÉ',
      'irishtimes': 'The Irish Times',
      'independent': 'Irish Independent',
      'thejournal': 'TheJournal.ie',
      'irishexaminer': 'Irish Examiner',
      'dublinlive': 'Dublin Live',
    }[key] ??
    key;

/// "Just now", "12 min ago", "3 hours ago", then a date. [now] is injectable for tests.
String publishedAgo(AppLocalizations l10n, String iso, {DateTime? now}) {
  final published = DateTime.tryParse(iso);
  if (published == null) return iso;
  final age = (now ?? DateTime.now()).toUtc().difference(published.toUtc());
  if (age.isNegative || age.inMinutes < 60) return l10n.newsMinutesAgo(age.isNegative ? 0 : age.inMinutes);
  if (age.inHours < 24) return l10n.newsHoursAgo(age.inHours);
  return l10n.date(iso);
}
