import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_detail_view.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  final job = jobResult.results.single;

  testWidgets('shows requirements, responsibilities and criteria', (tester) async {
    var opened = 0;
    await tester.pumpApp(
      Scaffold(
        body: JobDetailView(
          state: JobDetailState(id: 'li-1', job: job, status: SearchStatus.success, detail: jobDetail),
          onRetry: () {},
          onOpenJob: () => opened++,
        ),
      ),
      size: const Size(400, 2000),
    );
    expect(find.text('Senior Python Engineer'), findsOneWidget);
    expect(find.text('Requirements'), findsOneWidget);
    // Once in the requirements list, once in the full (markdown) description.
    expect(find.text('5+ years of Python'), findsNWidgets(2));
    expect(find.text('Responsibilities'), findsOneWidget);
    expect(find.text('Seniority: Mid-Senior level'), findsOneWidget);
    expect(find.text('66 applicants'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Open on LinkedIn'));
    expect(opened, 1);
  });

  testWidgets('keeps the header and offers a retry when details fail', (tester) async {
    var retried = 0;
    await tester.pumpApp(
      Scaffold(
        body: JobDetailView(
          state: JobDetailState(id: 'li-1', job: job, status: SearchStatus.failure, failure: AppFailure.upstream),
          onRetry: () => retried++,
          onOpenJob: () {},
        ),
      ),
    );
    expect(find.text('Senior Python Engineer'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Open on LinkedIn'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Try again'));
    expect(retried, 1);
  });

  testWidgets('job detail meets accessibility guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpApp(
      Scaffold(
        body: JobDetailView(
          state: JobDetailState(id: 'li-1', job: job, status: SearchStatus.success, detail: jobDetail),
          onRetry: () {},
          onOpenJob: () {},
        ),
      ),
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });
}
