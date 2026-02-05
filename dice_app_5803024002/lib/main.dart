import 'package:flutter/material.dart';
import 'widgets/widgets.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dice App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const DiceAppScreen(),
    );
  }
}

class DiceAppScreen extends StatefulWidget {
  const DiceAppScreen({super.key});

  @override
  State<DiceAppScreen> createState() => _DiceAppScreenState();
}

class _DiceAppScreenState extends State<DiceAppScreen> {
  int diceNumber = 1;

  void rollDice() {
    setState(() {
      diceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GradientContainer(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const StyledText(
            'Dice App',
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const StyledText(
                'Roll the Dice',
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              const SizedBox(height: 30),
              DiceWidget(diceNumber: diceNumber),
              const SizedBox(height: 30),
              DiceButton(
                onPressed: rollDice,
                label: 'Roll',
              ),
              const SizedBox(height: 20),
              StyledText(
                'You rolled: $diceNumber',
                fontSize: 24,
                color: Color.fromARGB(255, 255, 107, 53),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
