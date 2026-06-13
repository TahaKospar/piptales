import 'package:equatable/equatable.dart';
import 'package:piptales/features/data/models/quiz_model.dart';

abstract class StoryQuizState extends Equatable {
  const StoryQuizState();
  
  @override
  List<Object?> get props => [];
}

class StoryQuizInitial extends StoryQuizState {
  const StoryQuizInitial();
}

class StoryQuizLoading extends StoryQuizState {
  const StoryQuizLoading();
}

class StoryPlayingState extends StoryQuizState {
  final String storyText;
  final bool isRobotAnimating; 
  
  const StoryPlayingState({
    required this.storyText,
    this.isRobotAnimating = true,  
  });
  
  @override
  List<Object?> get props => [storyText, isRobotAnimating];
}

class QuizActiveState extends StoryQuizState {
  final QuizModel quiz;
  final bool isRobotShaking; 
  
  const QuizActiveState({
    required this.quiz,
    this.isRobotShaking = false,
  });
  
  @override
  List<Object?> get props => [quiz, isRobotShaking];
}

class QuizIncorrectState extends StoryQuizState {
  final QuizModel quiz;
  
  const QuizIncorrectState({required this.quiz});
  
  @override
  List<Object?> get props => [quiz];
}

class QuizSuccessState extends StoryQuizState {
  final QuizModel quiz;
  
  const QuizSuccessState({required this.quiz});
  
  @override
  List<Object?> get props => [quiz];
}

class StoryQuizError extends StoryQuizState {
  final String message;
  
  const StoryQuizError({required this.message});
  
  @override
  List<Object?> get props => [message];
}