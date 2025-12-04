import './question.dart';
import './answer.dart';
class Quiz {
  final List<Question> questions;
  final List<Answer> answers = [];
  final List<int> historyScores = [];
  
  Quiz({required this.questions});

  void addAnswer(Answer answer){
    answers.add(answer);
  }

  void addHistoryScore(int score){
    historyScores.add(score);
  }
  
  int getScore(){
    int score = 0 ;
    for(Answer answer in answers){
      if(answer.isCorrect()) score++;
    }
    return score;
  }
}