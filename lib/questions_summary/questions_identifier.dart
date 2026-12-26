import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/widgets/styled_circle_text.dart';

class QuestionsIdentifier extends StatelessWidget {
  const QuestionsIdentifier({super.key, required this.questionIndex, required this.isCorrectAnswer});

  final int questionIndex;
  final bool isCorrectAnswer;

  @override
  Widget build(BuildContext context) {
    int questionNumber = questionIndex + 1;

    return StyledCircleText(      
      questionNumber.toString(),
      backgroundColor: !isCorrectAnswer 
            ? const Color.fromARGB(255, 243, 71, 59) 
            : Color.fromARGB(255, 174, 106, 247),
      fontSize: 14,
    );
  }
}