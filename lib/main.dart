import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'dice_roller.dart';
import 'gradient_container.dart';

void main() {
  runApp(const DiceRollerApp());
}

class DiceRollerApp extends StatelessWidget {
  const DiceRollerApp({super.key, this.random});

  final Random? random;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dice Roller',
      home: Scaffold(
        body: GradientContainer(
          colors: const [Colors.red, Colors.blue],
          child: DiceRoller(random: random),
        ),
      ),
    );
  }
}
