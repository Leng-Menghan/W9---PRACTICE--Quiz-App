import 'package:flutter/material.dart';
import '../widgets/resultQuestion.dart';
import '../widgets/button.dart';
import '../../models/quiz.dart';

class ResultScreen extends StatelessWidget {
  final VoidCallback onPressRestart;
  final VoidCallback onPressHistory;
  final Quiz quiz;
  const ResultScreen({
    required this.onPressHistory,
    required this.onPressRestart,
    required this.quiz,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Your Quiz Score is", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        SizedBox(
          height: 100,
          width: 100,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: CircularProgressIndicator(
                  value: (quiz.getScore()/quiz.questions.length), 
                  backgroundColor: Colors.red,
                  color: Colors.green,
                  strokeWidth:15,
                ),
              ),
              Text("${quiz.getScore()}/${quiz.questions.length}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),)
            ],
          )
        ),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.all(0),
            itemCount: quiz.answers.length,
            itemBuilder: (context, index) {
              return ResultQuestion(
                number: index+1, 
                answer: quiz.answers[index]
              );
            }
          )
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            QuizButton(onPress: onPressHistory, name: "History", backgroundColor: Colors.yellow,),
            SizedBox(width: 20),
            QuizButton(onPress: onPressRestart, name: "Restart", backgroundColor: Colors.green,),
          ],
        )
      ],
    );
  }
}




