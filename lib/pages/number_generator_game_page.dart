import 'dart:math';
import 'package:material_ui/material_ui.dart';

class NumberGeneratorGamePage extends StatefulWidget {
  const NumberGeneratorGamePage({super.key});

  @override
  State<NumberGeneratorGamePage> createState() =>
      _NumberGeneratorGamePageState();
}

class _NumberGeneratorGamePageState
    extends State<NumberGeneratorGamePage> {

  int number1 = 0;
  int number2 = 0;
  int correct = 0;
  int incorrect = 0;

  String result = '';

  void generateNumber() {
    setState(() {
      number1 = Random().nextInt(10) + 1;
      number2 = Random().nextInt(10) + 1;
    });
  }

  void checkAnswer(bool same) {
    setState(() {
      if ((number1 == number2) == same) {
        correct++;
      } else {
        incorrect++;
      }

      if (correct + incorrect == 10) {
        result = correct > incorrect ? 'You Win!' : 'You Lose!';
      } else {
        number1 = Random().nextInt(10) + 1;
        number2 = Random().nextInt(10) + 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                Container(
                  height: 100,
                  width: 100,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    '$number1',
                    style: const TextStyle(fontSize: 35),
                  ),
                ),

                Container(
                  height: 100,
                  width: 100,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    '$number2',
                    style: const TextStyle(fontSize: 35),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              'Result',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text('Correct: $correct',
                style: const TextStyle(fontSize: 20)),

            Text('Incorrect: $incorrect',
                style: const TextStyle(fontSize: 20)),

            const SizedBox(height: 20),

            const Text('Are the numbers equal?'),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: correct + incorrect < 10
                      ? () => checkAnswer(true)
                      : null,
                  child: const Text('Same'),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: correct + incorrect < 10
                      ? () => checkAnswer(false)
                      : null,
                  child: const Text('Different'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              result,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  correct = 0;
                  incorrect = 0;
                  result = '';
                  number1 = 0;
                  number2 = 0;
                });
                generateNumber();
              },
              child: const Text('Restart Game'),
            ),
          ],
        ),
      ),
    );
  }
}