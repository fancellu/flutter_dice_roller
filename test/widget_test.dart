import 'dart:math';

import 'package:first_app/gradient_container.dart';
import 'package:first_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _FakeRandom implements Random {
  _FakeRandom(this._values);

  final List<int> _values;
  int _index = 0;

  @override
  int nextInt(int max) {
    final value = _values[_index % _values.length];
    _index++;
    return value;
  }

  @override
  bool nextBool() => throw UnimplementedError();

  @override
  double nextDouble() => throw UnimplementedError();
}

void main() {
  testWidgets('displays initial dice roll and updates on tap', (tester) async {
    // Values are 0-based; DiceRoller adds 1 -> expects rolls 3, 5, 5.
    final fakeRandom = _FakeRandom([2, 4, 4]);

    await tester.pumpWidget(DiceRollerApp(random: fakeRandom));

    expect(find.text('Roll the dice'), findsOneWidget);
    expect(find.bySemanticsLabel('Dice showing 3'), findsOneWidget);

    var image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/images/dice-3.png');

    // First roll: changes face from 3 to 5 and animates a full turn.
    await tester.tap(find.text('Roll the dice'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));

    final rotation = tester.widget<RotationTransition>(
      find.ancestor(
        of: find.byType(Image),
        matching: find.byType(RotationTransition),
      ),
    );
    expect(rotation.turns.value, greaterThan(0.0));
    expect(rotation.turns.value, lessThan(1.0));

    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Dice showing 5'), findsOneWidget);
    image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/images/dice-5.png');
    expect(rotation.turns.value, 1.0);

    // Second roll: consecutive duplicate face still triggers a fresh spin.
    await tester.tap(find.text('Roll the dice'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));

    expect(rotation.turns.value, greaterThan(0.0));
    expect(rotation.turns.value, lessThan(1.0));

    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Dice showing 5'), findsOneWidget);
    expect(rotation.turns.value, 1.0);
  });

  testWidgets('tapping the dice image rolls and spins even with reduced motion', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(
      tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
    );

    // 0-based: 0 -> dice 1, 5 -> dice 6.
    final fakeRandom = _FakeRandom([0, 5]);

    await tester.pumpWidget(DiceRollerApp(random: fakeRandom));

    expect(find.bySemanticsLabel('Dice showing 1'), findsOneWidget);

    await tester.tap(find.byType(Image));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));

    final rotation = tester.widget<RotationTransition>(
      find.ancestor(
        of: find.byType(Image),
        matching: find.byType(RotationTransition),
      ),
    );
    expect(rotation.turns.value, greaterThan(0.0));
    expect(rotation.turns.value, lessThan(1.0));

    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Dice showing 6'), findsOneWidget);
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/images/dice-6.png');
    expect(rotation.turns.value, 1.0);
  });

  testWidgets('GradientContainer renders child with vertical gradient', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: GradientContainer(
            colors: [Colors.red, Colors.blue],
            child: Text('Centered child'),
          ),
        ),
      ),
    );

    expect(find.text('Centered child'), findsOneWidget);

    final container = tester.widget<Container>(find.byType(Container));
    final decoration = container.decoration! as BoxDecoration;
    final gradient = decoration.gradient! as LinearGradient;

    expect(gradient.begin, AlignmentDirectional.topCenter);
    expect(gradient.end, AlignmentDirectional.bottomCenter);
    expect(gradient.colors, [Colors.red, Colors.blue]);
  });
}
