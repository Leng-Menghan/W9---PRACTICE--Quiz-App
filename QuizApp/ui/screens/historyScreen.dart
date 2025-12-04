import 'package:flutter/material.dart';
import '../widgets/button.dart';
import '../../models/quiz.dart';
import '../widgets/resultLine.dart';
class Historyscreen extends StatelessWidget {
  final Quiz quiz;
  final VoidCallback onPressRestart;
  const Historyscreen({
    required this.quiz,
    required this.onPressRestart,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final List<int> reversedList = quiz.historyScores.reversed.toList();
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          const Text("Your Previous Score", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(0),
              itemCount: reversedList.length,
              itemBuilder: (context, index) => ResultLine(earnedScore: reversedList[index], totalScore: quiz.questions.length, isCurrently: (index == 0) ? true: false,)
            ),
          ),
          const SizedBox(height: 20),
          QuizButton(name: 'Restart', onPress: onPressRestart, backgroundColor: Colors.green,),
        ],
      ),
    );
  }
}