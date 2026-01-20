import '../entities/essay.dart';
import '../entities/essay_submission.dart';

abstract class EssayRepository {
  Future<void> createEssay(Essay essay);
  Future<List<Essay>> getEssays({String? subject});
  Future<void> submitEssay(EssaySubmission submission);
  Future<List<EssaySubmission>> getSubmissionsByEssay(int essayId);
  Future<List<EssaySubmission>> getSubmissionsByStudent(int siswaId);
  Future<void> gradeSubmission(int submissionId, double score, String feedback);
}