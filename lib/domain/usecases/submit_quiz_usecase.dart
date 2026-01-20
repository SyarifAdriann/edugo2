import '../entities/attempt.dart';
import '../entities/quiz.dart';
import '../repositories/quiz_repository.dart';

class SubmitQuizUseCase {
  final QuizRepository repository;

  SubmitQuizUseCase(this.repository);

  Future<double> call(Quiz quiz, int siswaId, Map<int, String> answers) async {
    double score = 0;
    
    // Calculate score
    for (var question in quiz.questions!) {
      final selected = answers[question.id];
      if (selected != null && selected == question.correctOption) {
        score += question.weight;
      }
    }

    final attempt = QuizAttempt(
      quizId: quiz.id!,
      siswaId: siswaId,
      score: score,
      submittedAt: DateTime.now().toIso8601String(),
    );

    await repository.submitAttempt(attempt, answers);
    
    return score;
  }
}
