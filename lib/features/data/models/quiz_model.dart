import 'package:equatable/equatable.dart';

class QuizModel extends Equatable {
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String explanation;

  const QuizModel({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      question: json['question'] as String,
      options: List<String>.from(json['options']),
      correctAnswer: json['correct_answer'] as String,
      explanation: json['explanation'] as String,
    );
  }

  @override
  List<Object?> get props => [question, options, correctAnswer, explanation];
}