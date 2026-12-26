import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/widgets/styled_icon_button.dart';
import 'package:quiz_app/widgets/styled_text.dart';

class StartScreen extends StatelessWidget {

  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;
 
  @override
  Widget build(BuildContext context) {
    return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/quiz-logo.png",
                width:300,
                color: const Color.fromARGB(150, 255, 255, 255)
              ),
              // Opacity(
              //   opacity: 0.5,
              //   child: Image.asset("assets/images/quiz-logo.png", width:300)
              // ),
              const SizedBox(height: 80,),
              StyledText(
                "Learn anything the fun way!",
                fontSize: 24,                
              ),              
              SizedBox(height: 30,),
              StyledIconButton(
                label: "Start Quiz", 
                onPressed: startQuiz, 
                icon: Icon(Icons.arrow_right_alt)
              ),
            ],
          ),
        );
  }
}