import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/questions_summary/questions_identifier.dart';
import 'package:quiz_app/widgets/styled_text.dart';

class QuestionsItem extends StatelessWidget {

  const QuestionsItem({super.key, required this.summaryData});

  final Map<String, Object> summaryData;

  @override
  Widget build(BuildContext context) {
    bool isCorrectAnswer = summaryData['user_answer'] == summaryData['correct_answer'];

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionsIdentifier(
            questionIndex: summaryData['question_index'] as int, 
            isCorrectAnswer: isCorrectAnswer,
          ),
          SizedBox(width: 20,),
          Expanded(
            child: Column(              
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StyledText(
                  summaryData["question"] as String,
                  fontSize: 14,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 5),
                StyledText(
                  summaryData["user_answer"] as String,
                  fontWeight: isCorrectAnswer ? FontWeight.bold : FontWeight.normal,
                  color: !isCorrectAnswer 
                    ? const Color.fromARGB(255, 243, 71, 59) 
                    : Color.fromARGB(255, 174, 106, 247),
                ),
                StyledText(
                  summaryData["correct_answer"] as String,
                  fontWeight: !isCorrectAnswer ? FontWeight.bold : FontWeight.normal,
                ),
                
              ],
            ),
          )
        ],
      ),
    );
  }
}