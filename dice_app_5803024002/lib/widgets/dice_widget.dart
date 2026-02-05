import 'package:flutter/material.dart';

class DiceWidget extends StatelessWidget {
  const DiceWidget({
    super.key,
    required this.diceNumber,
  });

  final int diceNumber;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Image.asset(
        'assets/images/dice-$diceNumber.svg',
        width: 200,
        height: 200,
      ),
    );
  }
}
