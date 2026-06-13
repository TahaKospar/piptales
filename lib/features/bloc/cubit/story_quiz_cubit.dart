import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter/foundation.dart';
import '../../data/models/quiz_model.dart';
import '../../data/repositories/story_repository.dart';
import 'story_quiz_state.dart';

class StoryQuizCubit extends Cubit<StoryQuizState> {
  final StoryRepository _repository = StoryRepository();
  final FlutterTts _flutterTts = FlutterTts();
  
  QuizModel? _currentQuiz;
  String? _storyText;
  
  StoryQuizCubit() : super(const StoryQuizInitial()) {
    _initTTS();
  }
  
  Future<void> _initTTS() async {
    try {
      await _flutterTts.setSpeechRate(0.45);
      await _flutterTts.setPitch(1.2);
      
      _flutterTts.setCompletionHandler(() {
        if (!isClosed && _currentQuiz != null) {
          emit(QuizActiveState(quiz: _currentQuiz!));
        }
      });
      
      _flutterTts.setErrorHandler((message) {
        debugPrint('TTS Error: $message');
        if (!isClosed && _currentQuiz != null) {
          emit(QuizActiveState(quiz: _currentQuiz!));
        }
      });
      
    } catch (e) {
      debugPrint('TTS Init Error: $e');
    }
  }
  
  Future<void> startStory() async {
    emit(const StoryQuizLoading());
    
    try {
      final data = await _repository.loadStoryData();
      _storyText = data['story_text'] as String;
      _currentQuiz = _repository.parseQuiz(data);
      
      emit(StoryPlayingState(storyText: _storyText!));
      await _flutterTts.speak(_storyText!);
      
    } catch (e) {
      emit(StoryQuizError(message: 'Failed to load story: ${e.toString()}'));
    }
  }
  
  void checkAnswer(String selectedAnswer) {
    if (_currentQuiz == null) return;
    
    if (selectedAnswer == _currentQuiz!.correctAnswer) {
      _flutterTts.stop();
      emit(QuizSuccessState(quiz: _currentQuiz!));
    } else {
      emit(QuizIncorrectState(quiz: _currentQuiz!));
      
      Future.delayed(const Duration(seconds: 1), () {
        if (!isClosed && state is QuizIncorrectState) {
          emit(QuizActiveState(quiz: _currentQuiz!));
        }
      });
    }
  }
  
  @override
  Future<void> close() {
    _flutterTts.stop();
    return super.close();
  }
}