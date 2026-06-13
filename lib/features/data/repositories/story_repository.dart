import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/quiz_model.dart';

class StoryRepository {
  Future<Map<String, dynamic>> loadStoryData() async {
    try {
      final String jsonString =
          await rootBundle.loadString('assets/data/quiz.json');
      final Map<String, dynamic> data = json.decode(jsonString);
      return data;
    } catch (e) {
      throw Exception('Failed to load story data: $e');
    }
  }

  QuizModel parseQuiz(Map<String, dynamic> data) {
    return QuizModel.fromJson(data['quiz']);
  }
}
