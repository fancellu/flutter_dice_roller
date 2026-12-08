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

    // First roll: changes face from 3 to 5 and rotates by 1 turn.
    await tester.tap(find.text('Roll the dice'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Dice showing 5'), findsOneWidget);
    image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/images/dice-5.png');

    var rotation = tester.widget<AnimatedRotation>(
      find.byType(AnimatedRotation),
    );
    expect(rotation.turns, 1.0);

    // Second roll: consecutive duplicate face still increments rotation turns.
    await tester.tap(find.text('Roll the dice'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Dice showing 5'), findsOneWidget);
    rotation = tester.widget<AnimatedRotation>(find.byType(AnimatedRotation));
    expect(rotation.turns, 2.0);
  });

  testWidgets('tapping the dice image rolls and spins it', (tester) async {
    // 0-based: 0 -> dice 1, 5 -> dice 6.
    final fakeRandom = _FakeRandom([0, 5]);

    await tester.pumpWidget(DiceRollerApp(random: fakeRandom));

    expect(find.bySemanticsLabel('Dice showing 1'), findsOneWidget);

    await tester.tap(find.byType(Image));
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Dice showing 6'), findsOneWidget);
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/images/dice-6.png');

    final rotation = tester.widget<AnimatedRotation>(
      find.byType(AnimatedRotation),
    );
    expect(rotation.turns, 1.0);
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
