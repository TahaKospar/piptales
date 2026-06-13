import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:piptales/core/theme/app_theme.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  final bool isFullWidth;
  
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.isFullWidth = true,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 8,
        shadowColor: (color ?? AppTheme.primaryColor).withOpacity(0.5),
        minimumSize: Size(isFullWidth ? double.infinity : 150, 60),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Text(
        text,
        style: GoogleFonts.baloo2(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}