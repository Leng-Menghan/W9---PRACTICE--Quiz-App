import 'package:flutter/material.dart';
import 'package:flutter_practice/QuizApp/data/storages/question.dart';
import '../widgets/answerButton.dart';
import '../../models/question.dart';
import '../../models/quiz.dart';
import '../../models/answer.dart';

class QuestionScreen extends StatefulWidget {
  final Quiz quiz;
  final VoidCallback onPressLastQuestion;
  const QuestionScreen({
    required this.onPressLastQuestion,
    required this.quiz,
    super.key,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int questionIndex = 0;

  void onPress(String answer, Question question){
    widget.quiz.addAnswer(Answer(question: question, userAnswer: answer));
    if(questionIndex == questions.length-1){
      widget.quiz.addHistoryScore(widget.quiz.getScore());
      widget.onPressLastQuestion();
    }else{
      setState(() {
        questionIndex++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Question ${questionIndex+1} out of ${widget.quiz.questions.length}", style: TextStyle(color: Colors.blue),),
          const SizedBox(height: 10),
          Text(widget.quiz.questions[questionIndex].title, textAlign: TextAlign.center, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          ...widget.quiz.questions[questionIndex].answerChoices.map((answer) => 
            AnswerButton(answer: answer, onPress: () => onPress(answer, widget.quiz.questions[questionIndex]))
          ),
        ],
      ),
    );
  }
}
