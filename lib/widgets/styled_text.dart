import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class StyledText extends StatelessWidget {

  const StyledText(
    this.text, 
    {
      super.key, 
      this.fontSize=12, 
      this.color=const Color.fromARGB(255, 201, 153, 251),
      this.textAlign = TextAlign.center,
      this.fontWeight = FontWeight.normal,
    }
  );

  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign textAlign;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return  Text(
        text,
        style: GoogleFonts.lato(
          fontSize: fontSize, 
          color: color,    
          fontWeight: fontWeight,      
        ),
        textAlign: textAlign,
    );
  }
}