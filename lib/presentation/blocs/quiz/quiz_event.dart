import 'package:equatable/equatable.dart';
import '../../../domain/entities/quiz.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();
  @override
  List<Object?> get props => [];
}

class LoadQuizzes extends QuizEvent {
  final String? subject; // Added subject
  const LoadQuizzes({this.subject});
  @override
  List<Object?> get props => [subject];
}

class LoadQuizDetail extends QuizEvent {
  final int id;
  const LoadQuizDetail(this.id);
  @override
  List<Object?> get props => [id];
}

class CreateQuizEvent extends QuizEvent {
  final Quiz quiz;
  const CreateQuizEvent(this.quiz);
  @override
  List<Object?> get props => [quiz];
}

class SubmitQuizEvent extends QuizEvent {
  final Quiz quiz;
  final Map<int, String> answers;
  final int siswaId;
  const SubmitQuizEvent({required this.quiz, required this.answers, required this.siswaId});
  @override
  List<Object?> get props => [quiz, answers, siswaId];
}