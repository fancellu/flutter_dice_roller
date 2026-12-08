import 'dart:math';

import 'package:material_ui/material_ui.dart';

final _defaultRandom = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key, Random? random}) : _random = random;

  final Random? _random;

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  static const _diceFaces = 6;

  int _currentDiceRoll = 1;
  int _rollCount = 0;

  @override
  void initState() {
    super.initState();
    _currentDiceRoll = _nextRoll();
  }

  int _nextRoll() => (widget._random ?? _defaultRandom).nextInt(_diceFaces) + 1;

  void _rollDice() {
    setState(() {
      _currentDiceRoll = _nextRoll();
      _rollCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: _rollDice,
            borderRadius: BorderRadius.circular(24),
            child: AnimatedRotation(
              turns: _rollCount.toDouble(),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              child: Image.asset(
                'assets/images/dice-$_currentDiceRoll.png',
                width: 200,
                height: 200,
                gaplessPlayback: true,
                semanticLabel: 'Dice showing $_currentDiceRoll',
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        TextButton(
          onPressed: _rollDice,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 28),
          ),
          child: const Text('Roll the dice'),
        ),
      ],
    );
  }
}
