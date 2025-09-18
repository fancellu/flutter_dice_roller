// import 'styled_text.dart';
import 'package:flutter/material.dart';
import 'dice_roller.dart';

class MyContainer extends StatelessWidget {
  const MyContainer(this.firstColor, this.secondColor, {super.key});

  final Color firstColor;
  final Color secondColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topCenter,
          colors: [firstColor, secondColor],
        ),
      ),
      child: Center(child: const DiceRoller()),
    );
  }
}
