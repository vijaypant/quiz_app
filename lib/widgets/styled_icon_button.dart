import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class StyledIconButton extends StatelessWidget {

  const StyledIconButton({
    super.key,
    required this.label, 
    required this.onPressed, 
    required this.icon,
    this.fontSize=12,
    this.foregroundColor=Colors.white,
  });

  final String label;  
  final Icon icon;
  final void Function() onPressed;
  final double? fontSize;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed, 
      style: OutlinedButton.styleFrom(
        foregroundColor: foregroundColor,
        textStyle: GoogleFonts.lato(
          fontSize: fontSize,
          color: foregroundColor
        )
      ),
      icon: icon,
      label: Text(label,)
    );
  }
}