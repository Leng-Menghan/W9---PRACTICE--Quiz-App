import '../../models/question.dart';

List<Question> questions = [
  Question(
    title: "What programming language is used to develop Flutter apps?",
    answerChoices: ["Dart", "Java", "Kotlin", "Swift"],
    correctAnswer: "Dart",
  ),
  Question(
    title: "Which widget is used to create a scrollable list?",
    answerChoices: ["Column", "ListView", "Container", "Row"],
    correctAnswer: "ListView",
  ),
  Question(
    title: "Which of the following is a state management solution in Flutter?",
    answerChoices: ["Provider", "Bootstrap", "Vuex", "ReduxJS"],
    correctAnswer: "Provider",
  ),
  Question(
    title: "What is the purpose of the 'setState()' function?",
    answerChoices: [
      "Change widget color",
      "Update UI when state changes",
      "Start animations",
      "Restart the app"
    ],
    correctAnswer: "Update UI when state changes",
  ),
  Question(
    title: "Which command is used to create a new Flutter project?",
    answerChoices: [
      "flutter start",
      "flutter new",
      "flutter create",
      "flutter init"
    ],
    correctAnswer: "flutter create",
  ),
  Question(
    title: "Which widget is used to layout children vertically?",
    answerChoices: ["Row", "Column", "Stack", "Expanded"],
    correctAnswer: "Column",
  ),
  Question(
    title: "What file stores Flutter app dependencies?",
    answerChoices: [
      "main.dart",
      "index.js",
      "pubspec.yaml",
      "AndroidManifest.xml"
    ],
    correctAnswer: "pubspec.yaml",
  ),
  Question(
    title: "What is Flutter primarily used for?",
    answerChoices: [
      "Game engine",
      "Cross-platform app development",
      "Database management",
      "Operating system"
    ],
    correctAnswer: "Cross-platform app development",
  ),
];
