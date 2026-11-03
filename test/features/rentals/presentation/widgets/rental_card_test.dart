import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  testWidgets('is one labelled button with a tap action', (tester) async {
    final handle = tester.ensureSemantics();
    var taps = 0;
    await tester.pumpApp(RentalCard(ranked: topListing, onTap: () => taps++), center: true);

    final node = tester.getSemantics(find.byType(RentalCard));
    expect(
      node,
      isSemantics(
        isButton: true,
        hasTapAction: true,
        label: 'Rank 1, Score 81 out of 100, €2,300/month, Apartment 12, Hanover Quay, Grand Canal Dock, Dublin 2, '
            '2 beds, 2 baths, BER A3, 1.2 km away, 12 stops within 1 km',
        hint: 'Show details',
      ),
    );

    await tester.tap(find.byType(RentalCard));
    expect(taps, 1);
    handle.dispose();
  });

  for (final mode in ThemeMode.values.where((m) => m != ThemeMode.system)) {
    testWidgets('meets tap target, label and contrast guidelines ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(RentalCard(ranked: topListing, onTap: () {}), center: true, themeMode: mode);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  }

  testWidgets('survives 2x text on a narrow phone without overflow', (tester) async {
    await tester.pumpApp(
      RentalCard(ranked: topListing, onTap: () {}),
      size: const Size(320, 1600),
      textScale: 2,
      center: true,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows a private-landlord studio without price', (tester) async {
    await tester.pumpApp(RentalCard(ranked: rentalResult.results.last, onTap: () {}), center: true);
    expect(find.text('Price on request'), findsOneWidget);
    expect(find.text('Studio'), findsOneWidget);
    expect(find.text('No data'), findsWidgets); // missing score components are labelled, not blank
  });
}
