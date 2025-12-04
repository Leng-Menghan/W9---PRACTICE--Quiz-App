import 'package:flutter/material.dart';
import './ui/screens/startScreen.dart';
import './ui/screens/questionScreen.dart';
import './ui/screens/resultScreen.dart';
import './ui/screens/historyScreen.dart';
import './data/storages/quiz.dart';
import './models/quiz.dart';

enum Screen{start, question, result, history}

void main() {
  runApp(QuizApp(quiz: quiz));
}


class QuizApp extends StatefulWidget {
  final Quiz quiz;
  const QuizApp({required this.quiz, super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Screen currentScreen = Screen.start;
  void changeToScreen(Screen screen){
    if(screen == Screen.start){
      widget.quiz.answers.clear();
    }
    setState(() {
      currentScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: switch(currentScreen) {
            Screen.start => StartScreen(onPressStart: ()=> changeToScreen(Screen.question)),
            Screen.question => QuestionScreen(quiz: widget.quiz, onPressLastQuestion: () => changeToScreen(Screen.result)),
            Screen.result => ResultScreen(quiz: widget.quiz, onPressRestart: () => changeToScreen(Screen.start), onPressHistory: () => changeToScreen(Screen.history)),
            Screen.history => Historyscreen(quiz: widget.quiz, onPressRestart: () => changeToScreen(Screen.start))
        })
      )
    );
    
  }
}

