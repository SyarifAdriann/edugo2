import '../entities/quiz.dart';
import '../repositories/quiz_repository.dart';

class CreateQuizUseCase {
  final QuizRepository repository;

  CreateQuizUseCase(this.repository);

  Future<void> call(Quiz quiz) async {
    if (quiz.questions == null || quiz.questions!.length < 10) {
      throw Exception('Quiz must have at least 10 questions.');
    }

    double totalWeight = quiz.questions!.fold(0.0, (sum, q) => sum + q.weight);
    // Allow for small precision errors in floating point calculation
    if ((totalWeight - 100.0).abs() > 0.01) {
      throw Exception('Total weight of questions must be exactly 100. Current: $totalWeight');
    }

    await repository.createQuiz(quiz);
  }
}