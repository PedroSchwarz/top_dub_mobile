import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_filters_panel.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_results.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_tile.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  testWidgets('keywords are required and the error is shown as text', (tester) async {
    JobFilters? submitted;
    await tester.pumpApp(
      Scaffold(
        body: JobFiltersPanel(initialFilters: const JobFilters(), onSubmitted: (f) => submitted = f),
      ),
      size: const Size(400, 2000),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Search'));
    await tester.pump();
    expect(submitted, isNull);
    expect(find.text('Enter keywords to search'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextFormField, 'Keywords (required)'), 'flutter');
    await tester.tap(find.widgetWithText(FilterChip, 'Remote'));
    await tester.tap(find.widgetWithText(FilledButton, 'Search'));
    await tester.pump();
    expect(submitted?.query, 'flutter');
    expect(submitted?.workplace, {Workplace.remote});
  });

  testWidgets('results show source status, outside links and open job details', (tester) async {
    final opened = <String>[];
    final shown = <String>[];
    await tester.pumpApp(
      Scaffold(
        body: JobResults(
          status: SearchStatus.success,
          result: jobResult,
          failure: null,
          failureDetail: null,
          onRetry: () {},
          onOpenUrl: opened.add,
          onOpenJob: (job) => shown.add(job.id),
        ),
      ),
    );
    expect(find.text('1 job, newest first'), findsOneWidget);
    expect(find.text('LinkedIn: ok (1)'), findsOneWidget);
    expect(find.text('Indeed: error: HTTP 403'), findsOneWidget);

    await tester.tap(find.widgetWithText(ActionChip, 'Indeed'));
    await tester.tap(find.byType(JobTile));
    expect(opened, ['https://ie.indeed.com/jobs?q=python']);
    expect(shown, ['li-1']);
  });

  testWidgets('job tile meets accessibility guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpApp(JobTile(job: jobResult.results.single, position: 1, onTap: () {}), center: true);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });
}
