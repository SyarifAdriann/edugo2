import 'package:equatable/equatable.dart';
import '../../../domain/entities/quiz.dart';

abstract class QuizState extends Equatable {
  const QuizState();
  @override
  List<Object?> get props => [];
}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizListLoaded extends QuizState {
  final List<Quiz> quizzes;
  const QuizListLoaded(this.quizzes);
  @override
  List<Object?> get props => [quizzes];
}

class QuizDetailLoaded extends QuizState {
  final Quiz quiz;
  const QuizDetailLoaded(this.quiz);
  @override
  List<Object?> get props => [quiz];
}

class QuizOperationSuccess extends QuizState {
  final double? score; // Optional, for submission
  const QuizOperationSuccess({this.score});
  @override
  List<Object?> get props => [score];
}

class QuizFailure extends QuizState {
  final String message;
  const QuizFailure(this.message);
  @override
  List<Object?> get props => [message];
}
