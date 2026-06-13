import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:piptales/core/theme/app_theme.dart';
import '../../data/models/quiz_model.dart';

class QuizCard extends StatefulWidget {
  final QuizModel quiz;
  final bool isError;
  final Function(String) onAnswerSelected;

  const QuizCard({
    super.key,
    required this.quiz,
    required this.isError,
    required this.onAnswerSelected,
  });

  @override
  State<QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends State<QuizCard> with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void didUpdateWidget(covariant QuizCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isError && !oldWidget.isError) {
      _shakeController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shakeController,
      builder: (context, child) {
        final sineValue = sin(4 * pi * _shakeController.value);
        return Transform.translate(
          offset: Offset(sineValue * 10, 0),
          child: child,
        );
      },
      child: _buildCardContent(),
    );
  }

  Widget _buildCardContent() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: widget.isError ? AppTheme.errorColor : AppTheme.primaryColor.withOpacity(0.2),
          width: widget.isError ? 3 : 2,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.quiz,
                color: widget.isError ? AppTheme.errorColor : AppTheme.primaryColor,
                size: 30,
              ),
              const SizedBox(width: 10),
              Text(
                widget.isError ? '🤔 Oops! Try Again' : '📝 Quick Question!',
                style: GoogleFonts.baloo2(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.isError ? AppTheme.errorColor : AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            widget.quiz.question,
            style: GoogleFonts.nunito(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: widget.quiz.options.map((option) {
              return _buildOptionButton(option);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton(String option) {
    return ElevatedButton(
      onPressed: () => widget.onAnswerSelected(option),
      style: ElevatedButton.styleFrom(
        backgroundColor: _getOptionColor(option),
        foregroundColor: Colors.white,
        elevation: 6,
        shadowColor: _getOptionColor(option).withOpacity(0.4),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
      child: Text(
        option,
        style: GoogleFonts.baloo2(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Color _getOptionColor(String option) {
    final colors = [
      AppTheme.primaryColor,
      AppTheme.secondaryColor,
      const Color(0xFF4CAF50),
      const Color(0xFFFF9800),
      const Color(0xFF9C27B0),
    ];
    final index = option.hashCode.abs() % colors.length;
    return colors[index];
  }
}