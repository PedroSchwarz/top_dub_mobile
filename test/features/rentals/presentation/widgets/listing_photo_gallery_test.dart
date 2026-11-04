import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/features/rentals/presentation/widgets/listing_photo_gallery.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  const photos = ['https://photos.example/1_l.jpg', 'https://photos.example/2_l.jpg', 'https://photos.example/3_l.jpg'];

  testWidgets('pages through every photo with the buttons', (tester) async {
    await tester.pumpApp(const ListingPhotoGallery(photos: photos, address: 'Hanover Quay'), center: true);
    expect(find.text('1 / 3'), findsOneWidget);
    expect(find.bySemanticsLabel('Photo 1 of 3 of Hanover Quay'), findsOneWidget);

    await tester.tap(find.byTooltip('Next photo'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 3'), findsOneWidget);

    await tester.tap(find.byTooltip('Next photo'));
    await tester.pumpAndSettle();
    expect(find.text('3 / 3'), findsOneWidget);

    await tester.tap(find.byTooltip('Previous photo'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 3'), findsOneWidget);
  });

  testWidgets('swiping moves to the next photo and updates the counter', (tester) async {
    await tester.pumpApp(const ListingPhotoGallery(photos: photos, address: 'Hanover Quay'), center: true);
    await tester.fling(find.byType(CarouselView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('2 / 3'), findsOneWidget);
  });

  testWidgets('a single photo has no controls', (tester) async {
    await tester.pumpApp(
      const ListingPhotoGallery(photos: ['https://photos.example/1_l.jpg'], address: 'Hanover Quay'),
      center: true,
    );
    expect(find.byTooltip('Next photo'), findsNothing);
    expect(find.text('1 / 1'), findsNothing);
  });
}
