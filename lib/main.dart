import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:piptales/features/bloc/cubit/story_quiz_cubit.dart';
import 'package:piptales/features/presentation/screens/story_quiz_screen.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const PipTalesApp());
}

class PipTalesApp extends StatelessWidget {
  const PipTalesApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PipTales',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: BlocProvider(
        create: (context) => StoryQuizCubit(),
        child: const StoryQuizScreen(),
      ),
    );
  }
}