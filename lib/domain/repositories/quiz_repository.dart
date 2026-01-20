import '../entities/quiz.dart';
import '../entities/attempt.dart';

abstract class QuizRepository {
  Future<void> createQuiz(Quiz quiz);
  Future<List<Quiz>> getQuizzes({String? subject});
  Future<Quiz?> getQuizById(int id);
  Future<void> submitAttempt(QuizAttempt attempt, Map<int, String> answers);
  Future<List<QuizAttempt>> getAttemptsByStudent(int siswaId);
}