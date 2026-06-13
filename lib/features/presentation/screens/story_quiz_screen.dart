import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:piptales/core/theme/app_theme.dart';
import 'package:piptales/features/bloc/cubit/story_quiz_cubit.dart';
import 'package:piptales/features/bloc/cubit/story_quiz_state.dart';
import '../widgets/robot_header.dart';
import '../widgets/story_card.dart';
import '../widgets/quiz_card.dart';
import '../widgets/success_card.dart';

class StoryQuizScreen extends StatelessWidget {
  const StoryQuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: BlocConsumer<StoryQuizCubit, StoryQuizState>(
        listener: (context, state) {
          if (state is QuizSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('🎉 Correct! Great job! 🎉'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          }
          if (state is QuizIncorrectState) {
            HapticFeedback.lightImpact();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('🤔 Oops! Try again!'),
                backgroundColor: Colors.orange,
                duration: Duration(seconds: 1),
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const RobotHeader(),
                  const SizedBox(height: 24),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: _buildContent(state, context),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(StoryQuizState state, BuildContext context) {
    if (state is StoryQuizLoading) {
      return const Center(
        key: ValueKey('loading'),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
            ),
            SizedBox(height: 20),
            Text('Loading magical story...', style: TextStyle(fontSize: 16)),
          ],
        ),
      );
    }

    if (state is StoryPlayingState) {
      return StoryCard(
        key: const ValueKey('story'),
        storyText: state.storyText,
        showButton: false,
        onButtonPressed: () {},
      );
    }

    if (state is QuizActiveState) {
      return QuizCard(
        key: const ValueKey('quiz'),
        quiz: state.quiz,
        isError: false,
        onAnswerSelected: (answer) {
          context.read<StoryQuizCubit>().checkAnswer(answer);
        },
      );
    }

    if (state is QuizIncorrectState) {
      return QuizCard(
        key: const ValueKey('quiz_incorrect'),
        quiz: state.quiz,
        isError: true,
        onAnswerSelected: (answer) {
          context.read<StoryQuizCubit>().checkAnswer(answer);
        },
      );
    }

    if (state is QuizSuccessState) {
      return SuccessCard(key: const ValueKey('success'), quiz: state.quiz);
    }

    if (state is StoryQuizError) {
      return Center(
        key: const ValueKey('error'),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              state.message,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<StoryQuizCubit>().startStory();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: const Text(
                'Try Again',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
    }

    return StoryCard(
      key: const ValueKey('initial'),
      storyText:
          '✨ Ready for an adventure? ✨\n\nTap the button below to start!',
      showButton: true,
      onButtonPressed: () {
        context.read<StoryQuizCubit>().startStory();
      },
    );
  }
}
