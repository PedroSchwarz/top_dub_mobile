import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/presentation/widgets/article_card.dart';
import 'package:top_dub/features/news/presentation/widgets/news_controls.dart';
import 'package:top_dub/features/news/presentation/widgets/news_labels.dart';
import 'package:top_dub/features/news/presentation/widgets/news_results.dart';
import 'package:top_dub/l10n/app_localizations_en.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  final now = DateTime.utc(2026, 11, 3, 18);
  final l10n = AppLocalizationsEn();

  // Widget tests get date data from GlobalMaterialLocalizations; this plain test doesn't.
  setUpAll(() => initializeDateFormatting('en'));

  test('publishedAgo: minutes, hours, then a date', () {
    expect(publishedAgo(l10n, '2026-11-03T17:59:30+00:00', now: now), 'Just now');
    expect(publishedAgo(l10n, '2026-11-03T17:40:00+00:00', now: now), '20 min ago');
    expect(publishedAgo(l10n, '2026-11-03T15:00:00+00:00', now: now), '3 hours ago');
    expect(publishedAgo(l10n, '2026-11-01T09:00:00+00:00', now: now), 'Nov 1, 2026');
    expect(publishedAgo(l10n, '2026-11-03T18:05:00+00:00', now: now), 'Just now'); // clock skew
    expect(publishedAgo(l10n, 'yesterday', now: now), 'yesterday');
  });

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('article card is one labelled button and meets guidelines (${mode.name})', (tester) async {
      final handle = tester.ensureSemantics();
      var taps = 0;
      await tester.pumpApp(
        ArticleCard(article: newsResult.results.first, now: now, onTap: () => taps++),
        center: true,
        themeMode: mode,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));

      final node = tester.getSemantics(find.byType(ArticleCard));
      // The card's text is merged up into this node.
      final label = node.getSemanticsData().label;
      expect(node, isSemantics(isButton: true, hasTapAction: true, hint: 'Opens the full story in your browser'));
      expect(label, contains('Luas Green line delays'));
      expect(label, contains('Dublin Live'));
      expect(label, contains('20 min ago'));

      await tester.tap(find.byType(ArticleCard));
      expect(taps, 1);
      handle.dispose();
    });
  }

  testWidgets('article card survives 2x text', (tester) async {
    await tester.pumpApp(
      ArticleCard(article: newsResult.results.first, now: now, onTap: () {}),
      center: true,
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('results list stories and show only failing feeds', (tester) async {
    final opened = <String>[];
    await tester.pumpApp(
      Scaffold(
        body: NewsResults(
          status: SearchStatus.success,
          result: newsResult,
          failure: null,
          failureDetail: null,
          onRetry: () {},
          onRefresh: () async {},
          onOpenUrl: opened.add,
          now: now,
        ),
      ),
    );
    expect(find.text('2 stories, newest first'), findsOneWidget);
    expect(find.text('Irish Examiner: error: HTTP 503'), findsOneWidget);
    expect(find.textContaining('RTÉ: ok'), findsNothing);

    await tester.tap(find.text('Cork harbour plan approved'));
    expect(opened, ['https://www.rte.ie/news/cork-1']);
  });

  testWidgets('controls switch scope and submit or clear the filter', (tester) async {
    final scopes = <NewsScope>[];
    final filters = <String>[];
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpApp(
      Scaffold(
        body: NewsControls(
          scope: NewsScope.ireland,
          filterController: controller,
          onScopeChanged: scopes.add,
          onFilterSubmitted: filters.add,
        ),
      ),
    );

    await tester.tap(find.text('Dublin'));
    expect(scopes, [NewsScope.dublin]);

    await tester.enterText(find.widgetWithText(TextField, 'Filter headlines'), '  luas ');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    await tester.tap(find.byTooltip('Clear filter'));
    expect(filters, ['luas', '']);
    expect(controller.text, isEmpty);
  });
}
