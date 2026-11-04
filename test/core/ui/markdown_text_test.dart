import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/core/ui/markdown_text.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('MarkdownText.normalize', () {
    test('turns "•" lines into list items and keeps other text', () {
      expect(MarkdownText.normalize('Perks:\n• Gym\n  · Parking\r\nCall 5*'), 'Perks:\n- Gym\n  - Parking\nCall 5*');
    });
  });

  group('MarkdownText.plainText', () {
    test('drops markdown syntax and joins blocks with spaces', () {
      expect(
        MarkdownText.plainText('## Heading\n\nSome **bold** and [a link](https://x.ie).\n\n- one\n- two'),
        'Heading Some bold and a link. one two',
      );
    });

    test('leaves plain text untouched', () {
      expect(MarkdownText.plainText('Gardaí appeal for witnesses'), 'Gardaí appeal for witnesses');
    });
  });

  testWidgets('renders emphasis, bullets and single line breaks', (tester) async {
    await tester.pumpApp(
      const SingleChildScrollView(child: MarkdownText('**Bright** two-bed\nClose to Luas\n• Balcony\n• Parking')),
    );

    expect(find.textContaining('Bright', findRichText: true), findsOneWidget);
    expect(find.textContaining('Close to Luas', findRichText: true), findsOneWidget);
    expect(find.textContaining('Balcony', findRichText: true), findsOneWidget);
    expect(find.textContaining('•', findRichText: true), findsNWidgets(2));
    expect(find.textContaining('**', findRichText: true), findsNothing);
  });
}
