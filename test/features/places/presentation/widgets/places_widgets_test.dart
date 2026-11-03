import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/widgets/place_card.dart';
import 'package:top_dub/features/places/presentation/widgets/places_controls.dart';
import 'package:top_dub/features/places/presentation/widgets/places_results.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  final castle = placesResult.results.first;

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('place card meets guidelines with purpose-named actions (${mode.name})', (tester) async {
      final handle = tester.ensureSemantics();
      final actions = <String>[];
      await tester.pumpApp(
        PlaceCard(place: castle, onReadMore: () => actions.add('wiki'), onOpenMap: () => actions.add('map')),
        center: true,
        themeMode: mode,
        size: const Size(400, 1000),
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));

      // Each action says which place it's for, since many cards are on screen at once.
      expect(find.bySemanticsLabel('Read more about Dublin Castle on Wikipedia'), findsOneWidget);
      expect(find.bySemanticsLabel('Show Dublin Castle on a map'), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('Rank 1|#1|1st')), findsWidgets);

      await tester.tap(find.text('Map'));
      await tester.tap(find.text('Read more'));
      expect(actions, ['map', 'wiki']);
      handle.dispose();
    });
  }

  testWidgets('place without coordinates has no map button; survives 2x text', (tester) async {
    await tester.pumpApp(
      PlaceCard(place: placesResult.results.last, onReadMore: () {}, onOpenMap: null),
      center: true,
      textScale: 2,
      size: const Size(400, 1400),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Map'), findsNothing);
    expect(find.text('On Wikipedia in 1 language'), findsOneWidget);
  });

  testWidgets('results open Wikipedia and map links', (tester) async {
    final opened = <String>[];
    await tester.pumpApp(
      Scaffold(
        body: PlacesResults(
          status: SearchStatus.success,
          result: placesResult,
          failure: null,
          failureDetail: null,
          onRetry: () {},
          onOpenUrl: opened.add,
        ),
      ),
      size: const Size(400, 2400),
    );
    expect(find.text('2 places, most famous first'), findsOneWidget);
    expect(find.text('0.7 km from the city centre'), findsOneWidget);
    await tester.tap(find.text('Map'));
    expect(opened, [castle.mapsUrl]);
  });

  testWidgets('controls change region and category', (tester) async {
    final queries = <PlacesQuery>[];
    await tester.pumpApp(
      Scaffold(
        body: PlacesControls(query: const PlacesQuery(), onChanged: queries.add),
      ),
    );
    await tester.tap(find.text('All of Ireland'));
    // Categories sit in one sideways-scrolling row; bring the chip into view first.
    await tester.ensureVisible(find.widgetWithText(ChoiceChip, 'Nature'));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Nature'));
    expect(queries, [
      const PlacesQuery(region: PlaceRegion.ireland),
      const PlacesQuery(category: PlaceCategory.nature),
    ]);
  });
}
