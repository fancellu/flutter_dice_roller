import 'dart:math';

import 'package:material_ui/material_ui.dart';

final _defaultRandom = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key, Random? random}) : _random = random;

  final Random? _random;

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller>
    with SingleTickerProviderStateMixin {
  static const _diceFaces = 6;

  late final AnimationController _controller;
  late final CurvedAnimation _spinAnimation;
  int _currentDiceRoll = 1;

  @override
  void initState() {
    super.initState();
    _currentDiceRoll = _nextRoll();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      animationBehavior: AnimationBehavior.preserve,
    );
    _spinAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _spinAnimation.dispose();
    _controller.dispose();
    super.dispose();
  }

  int _nextRoll() => (widget._random ?? _defaultRandom).nextInt(_diceFaces) + 1;

  void _rollDice() {
    setState(() {
      _currentDiceRoll = _nextRoll();
    });
    _controller.forward(from: 0);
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
            child: RotationTransition(
              turns: _spinAnimation,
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
