import 'package:sqflite/sqflite.dart';
import '../../domain/entities/attempt.dart';
import '../../domain/entities/quiz.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../database/database_helper.dart';
import '../models/attempt_model.dart';
import '../models/question_model.dart';
import '../models/quiz_model.dart';

class QuizRepositoryImpl implements QuizRepository {
  final DatabaseHelper dbHelper;

  QuizRepositoryImpl(this.dbHelper);

  @override
  Future<void> createQuiz(Quiz quiz) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      final quizModel = QuizModel(
        title: quiz.title,
        subject: quiz.subject,
        durationMinutes: quiz.durationMinutes,
        deadline: quiz.deadline,
        guruId: quiz.guruId,
        createdAt: quiz.createdAt,
      );
      
      final quizId = await txn.insert('quizzes', quizModel.toJson());

      if (quiz.questions != null) {
        for (var q in quiz.questions!) {
          final qModel = QuestionModel(
            quizId: quizId,
            questionText: q.questionText,
            optionA: q.optionA,
            optionB: q.optionB,
            optionC: q.optionC,
            optionD: q.optionD,
            correctOption: q.correctOption,
            weight: q.weight,
          );
          await txn.insert('questions', qModel.toJson());
        }
      }
    });
  }

  @override
  Future<List<Quiz>> getQuizzes({String? subject}) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'quizzes',
      where: subject != null ? 'subject = ?' : null,
      whereArgs: subject != null ? [subject] : null,
      orderBy: 'created_at DESC',
    );
    return maps.map((e) => QuizModel.fromJson(e)).toList();
  }

  @override
  Future<Quiz?> getQuizById(int id) async {
    final db = await dbHelper.database;
    final maps = await db.query('quizzes', where: 'id = ?', whereArgs: [id]);
    
    if (maps.isNotEmpty) {
      final quizModel = QuizModel.fromJson(maps.first);
      final qMaps = await db.query('questions', where: 'quiz_id = ?', whereArgs: [id]);
      final questions = qMaps.map((e) => QuestionModel.fromJson(e)).toList();
      return quizModel.copyWithQuestions(questions);
    }
    return null;
  }

  @override
  Future<void> submitAttempt(QuizAttempt attempt, Map<int, String> answers) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      final attemptModel = AttemptModel(
        quizId: attempt.quizId,
        siswaId: attempt.siswaId,
        score: attempt.score,
        submittedAt: attempt.submittedAt,
      );
      
      final attemptId = await txn.insert('quiz_attempts', attemptModel.toJson());

      for (var entry in answers.entries) {
        await txn.insert('quiz_answers', {
          'attempt_id': attemptId,
          'question_id': entry.key,
          'selected_option': entry.value,
        });
      }
    });
  }

  @override
  Future<List<QuizAttempt>> getAttemptsByStudent(int siswaId) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'quiz_attempts',
      where: 'siswa_id = ?',
      whereArgs: [siswaId],
      orderBy: 'submitted_at DESC',
    );
    return maps.map((e) => AttemptModel.fromJson(e)).toList();
  }
}