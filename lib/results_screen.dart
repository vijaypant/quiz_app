import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/widgets/styled_icon_button.dart';
import 'package:quiz_app/widgets/styled_text.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_summary/questions_summary.dart';


class ResultsScreen extends StatelessWidget {

  const ResultsScreen({super.key, required this.selectedAnswers, required this.startQuiz});

  final List<String> selectedAnswers;
  final void Function() startQuiz;

  List<Map<String, Object>> getResultSummary() {
    List<Map<String, Object>> results = [];

    for(int i=0; i<selectedAnswers.length; i++) {
      results.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': selectedAnswers[i],
      });
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getResultSummary();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data) => data['user_answer']==data['correct_answer']).length;


    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StyledText(
              "You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!",
              fontSize: 24,
            ),
            SizedBox(height: 30,),
            QuestionsSummary(summaryData),
            SizedBox(height: 30,),
            StyledIconButton(label: "Retake Quiz", onPressed: startQuiz, icon: Icon(Icons.refresh)),
          ],
        ),
      ),
    );
  }
}