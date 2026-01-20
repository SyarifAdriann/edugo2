import '../../domain/entities/essay_submission.dart';

class EssaySubmissionModel extends EssaySubmission {
  const EssaySubmissionModel({
    super.id,
    required super.essayId,
    required super.siswaId,
    super.answerText,
    super.attachmentPath,
    super.score,
    super.feedback,
    required super.submittedAt,
    super.gradedAt,
  });

  factory EssaySubmissionModel.fromJson(Map<String, dynamic> json) {
    return EssaySubmissionModel(
      id: json['id'],
      essayId: json['essay_id'],
      siswaId: json['siswa_id'],
      answerText: json['answer_text'],
      attachmentPath: json['attachment_path'],
      score: json['score'],
      feedback: json['feedback'],
      submittedAt: json['submitted_at'],
      gradedAt: json['graded_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'essay_id': essayId,
      'siswa_id': siswaId,
      'answer_text': answerText,
      'attachment_path': attachmentPath,
      'score': score,
      'feedback': feedback,
      'submitted_at': submittedAt,
      'graded_at': gradedAt,
    };
  }
}
