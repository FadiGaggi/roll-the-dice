import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roll_the_dice/main.dart';

void main() {
  testWidgets('roll shows a value from 1 to 6 with the matching image', (
    tester,
  ) async {
    await tester.pumpWidget(const DiceApp());
    final seen = <int>{};

    for (var i = 0; i < 100; i++) {
      await tester.tap(find.text('Hodiť kockou'));
      await tester.pump();

      final label = tester.widget<Text>(find.textContaining('Hodená hodnota'));
      final value = int.parse(label.data!.split(' ').last);
      final image =
          tester.widget<Image>(find.byType(Image)).image as AssetImage;

      expect(value, inInclusiveRange(1, 6));
      expect(image.assetName, 'assets/images/dice-$value.png');
      seen.add(value);
    }

    expect(seen, {1, 2, 3, 4, 5, 6});
  });
}
