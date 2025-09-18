import 'styled_text.dart';
import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topCenter,
          colors: [Colors.deepPurple, Colors.purple],
        ),
      ),
      child: Center(
        child: StyledText("Hurroh!!x"), // Comma here
      ),
    );
  }
}
