import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class StyledCircleText extends StatelessWidget {

  const StyledCircleText(
    this.text, 
    {
      super.key, 
      this.fontSize=12, 
      this.color=const Color.fromARGB(255, 201, 153, 251),
      this.textAlign = TextAlign.center,
      this.fontWeight = FontWeight.bold,
      this.backgroundColor=const Color.fromARGB(255, 174, 106, 247),
    }
  );

  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign textAlign;
  final FontWeight fontWeight;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,        
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
          text,
          style: GoogleFonts.lato(
            fontSize: fontSize, 
            color: color,    
            fontWeight: fontWeight,      
          ),
          textAlign: textAlign,
      ),
    );
  }
}