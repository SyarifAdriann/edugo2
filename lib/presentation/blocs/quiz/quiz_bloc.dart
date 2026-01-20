import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/quiz_repository.dart';
import '../../../domain/usecases/create_quiz_usecase.dart';
import '../../../domain/usecases/submit_quiz_usecase.dart';
import 'quiz_event.dart';
import 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository repository;

  QuizBloc({required this.repository}) : super(QuizInitial()) {
    on<LoadQuizzes>(_onLoadQuizzes);
    on<LoadQuizDetail>(_onLoadQuizDetail);
    on<CreateQuizEvent>(_onCreateQuiz);
    on<SubmitQuizEvent>(_onSubmitQuiz);
  }

  Future<void> _onLoadQuizzes(LoadQuizzes event, Emitter<QuizState> emit) async {
    emit(QuizLoading());
    try {
      final quizzes = await repository.getQuizzes(subject: event.subject);
      emit(QuizListLoaded(quizzes));
    } catch (e) {
      emit(QuizFailure(e.toString()));
    }
  }

  Future<void> _onLoadQuizDetail(LoadQuizDetail event, Emitter<QuizState> emit) async {
    emit(QuizLoading());
    try {
      final quiz = await repository.getQuizById(event.id);
      if (quiz != null) {
        emit(QuizDetailLoaded(quiz));
      } else {
        emit(const QuizFailure('Quiz not found'));
      }
    } catch (e) {
      emit(QuizFailure(e.toString()));
    }
  }

  Future<void> _onCreateQuiz(CreateQuizEvent event, Emitter<QuizState> emit) async {
    emit(QuizLoading());
    try {
      final useCase = CreateQuizUseCase(repository);
      await useCase(event.quiz);
      emit(const QuizOperationSuccess());
    } catch (e) {
      emit(QuizFailure(e.toString()));
    }
  }

  Future<void> _onSubmitQuiz(SubmitQuizEvent event, Emitter<QuizState> emit) async {
    emit(QuizLoading());
    try {
      final useCase = SubmitQuizUseCase(repository);
      final score = await useCase(event.quiz, event.siswaId, event.answers);
      emit(QuizOperationSuccess(score: score));
    } catch (e) {
      emit(QuizFailure(e.toString()));
    }
  }
}