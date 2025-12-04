import 'package:flutter/material.dart';
import '../widgets/button.dart';

class StartScreen extends StatelessWidget {
  final VoidCallback onPressStart;
  const StartScreen({
    required this.onPressStart,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Welcome to Flutter Quiz", 
          textAlign: TextAlign.center, 
          style: TextStyle(fontSize: 40, color: Colors.blue, fontWeight: FontWeight.bold),),
        Expanded(
          child: Center(
            child:Image.asset('assets/quizApp/flutterQuiz.png')
          ),
        ),
        QuizButton(name: 'Start quiz', onPress: onPressStart, backgroundColor: Colors.green,),
      ]
      
    );
  }
}