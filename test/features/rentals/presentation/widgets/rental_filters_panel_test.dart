import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_filters_panel.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  Future<RentalFilters?> pumpAndSubmit(WidgetTester tester, Map<String, String> fields, {List<String> chips = const []}) async {
    RentalFilters? submitted;
    await tester.pumpApp(
      Scaffold(body: RentalFiltersPanel(initialFilters: const RentalFilters(), onSubmitted: (f) => submitted = f)),
      size: const Size(400, 2400),
    );
    for (final MapEntry(:key, :value) in fields.entries) {
      await tester.enterText(find.widgetWithText(TextFormField, key), value);
    }
    for (final chip in chips) {
      await tester.tap(find.widgetWithText(FilterChip, chip));
    }
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Search'));
    await tester.pump();
    return submitted;
  }

  testWidgets('submits typed filters', (tester) async {
    final filters = await pumpAndSubmit(
      tester,
      {'Commute to': 'Barrow Street', 'Max rent (€/month)': '2500', 'Min beds': '1'},
      chips: ['Parking'],
    );
    expect(filters, isNotNull);
    expect(filters!.target, 'Barrow Street');
    expect(filters.maxPrice, 2500);
    expect(filters.minBeds, 1);
    expect(filters.mustHave, {Perk.parking});
  });

  testWidgets('shows an announced error instead of submitting a bad range', (tester) async {
    final filters = await pumpAndSubmit(tester, {'Min rent (€/month)': '3000', 'Max rent (€/month)': '2000'});
    expect(filters, isNull);
    expect(find.text("Can't be more than the maximum"), findsOneWidget);
  });

  testWidgets('rejects non-numbers', (tester) async {
    final filters = await pumpAndSubmit(tester, {'Max beds': 'two'});
    expect(filters, isNull);
    expect(find.text('Enter a whole number'), findsOneWidget);
  });

  testWidgets('fits at 2x text', (tester) async {
    await tester.pumpApp(
      Scaffold(body: RentalFiltersPanel(initialFilters: const RentalFilters(), onSubmitted: (_) {})),
      size: const Size(360, 800),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });
}
