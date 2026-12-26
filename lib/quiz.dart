
import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/results_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {

  var activeScreen="start-screen";
  List<String> selectedAnswers = [];

  void switchScreen() {
    setState(() {
      selectedAnswers = [];
      activeScreen = "questions-screen";
    });
  }

  void selectAnswer(String answer) {
    setState(() {
      selectedAnswers.add(answer);

      if(selectedAnswers.length == questions.length) {
        setState(() {
          //selectedAnswers = []; //reset answers.
          //activeScreen = "start-screen";
          activeScreen = "results-screen";
        });
      }
    });
  }

  @override
  Widget build(BuildContext ctx) {
    Widget screenWidget = StartScreen(switchScreen);

    if (activeScreen == "questions-screen") {      
      screenWidget = QuestionsScreen(onSelectAnswer: selectAnswer);
    }

    if (activeScreen == "results-screen"){
      screenWidget = ResultsScreen(
        selectedAnswers: selectedAnswers,
        startQuiz: switchScreen,
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color.fromARGB(255, 62, 20, 161), Color.fromARGB(255, 53, 2, 172)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,  
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }

}