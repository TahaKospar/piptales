import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:piptales/core/theme/app_theme.dart';
import 'custom_button.dart';

class StoryCard extends StatelessWidget {
  final String storyText;
  final bool showButton;
  final VoidCallback onButtonPressed;

  const StoryCard({
    super.key,
    required this.storyText,
    required this.showButton,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(28),
        image: DecorationImage(
          image: AssetImage('assets/images/story_bg.png'),
          fit: BoxFit.cover,
          opacity: 0.1, 
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.2),
          width: 2,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.auto_awesome,
            size: 40,
            color: AppTheme.primaryColor,
          ),
          const SizedBox(height: 20),
          Text(
            storyText,
            style: GoogleFonts.nunito(
              fontSize: 18,
              height: 1.6,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          if (showButton) ...[
            const SizedBox(height: 30),
            CustomButton(
              text: '📖 READ STORY',
              onPressed: onButtonPressed,
              color: AppTheme.primaryColor,
            ),
          ],
        ],
      ),
    );
  }
}
