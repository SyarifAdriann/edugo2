import 'package:sqflite/sqflite.dart';
import '../../domain/entities/essay.dart';
import '../../domain/entities/essay_submission.dart';
import '../../domain/repositories/essay_repository.dart';
import '../database/database_helper.dart';
import '../models/essay_model.dart';
import '../models/essay_submission_model.dart';

class EssayRepositoryImpl implements EssayRepository {
  final DatabaseHelper dbHelper;

  EssayRepositoryImpl(this.dbHelper);

  @override
  Future<void> createEssay(Essay essay) async {
    final db = await dbHelper.database;
    final model = EssayModel(
      title: essay.title,
      description: essay.description,
      subject: essay.subject,
      deadline: essay.deadline,
      guruId: essay.guruId,
      createdAt: essay.createdAt,
    );
    await db.insert('essays', model.toJson());
  }

  @override
  Future<List<Essay>> getEssays({String? subject}) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'essays',
      where: subject != null ? 'subject = ?' : null,
      whereArgs: subject != null ? [subject] : null,
      orderBy: 'created_at DESC',
    );
    return maps.map((e) => EssayModel.fromJson(e)).toList();
  }

  @override
  Future<void> submitEssay(EssaySubmission submission) async {
    final db = await dbHelper.database;
    final model = EssaySubmissionModel(
      essayId: submission.essayId,
      siswaId: submission.siswaId,
      answerText: submission.answerText,
      attachmentPath: submission.attachmentPath,
      submittedAt: submission.submittedAt,
    );
    await db.insert('essay_submissions', model.toJson());
  }

  @override
  Future<List<EssaySubmission>> getSubmissionsByEssay(int essayId) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'essay_submissions',
      where: 'essay_id = ?',
      whereArgs: [essayId],
      orderBy: 'submitted_at ASC',
    );
    return maps.map((e) => EssaySubmissionModel.fromJson(e)).toList();
  }

  @override
  Future<List<EssaySubmission>> getSubmissionsByStudent(int siswaId) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      'essay_submissions',
      where: 'siswa_id = ?',
      whereArgs: [siswaId],
      orderBy: 'submitted_at DESC',
    );
    return maps.map((e) => EssaySubmissionModel.fromJson(e)).toList();
  }

  @override
  Future<void> gradeSubmission(int submissionId, double score, String feedback) async {
    final db = await dbHelper.database;
    await db.update(
      'essay_submissions',
      {
        'score': score,
        'feedback': feedback,
        'graded_at': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [submissionId],
    );
  }
}