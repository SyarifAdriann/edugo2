import '../../domain/entities/attempt.dart';

class AttemptModel extends QuizAttempt {
  const AttemptModel({
    super.id,
    required super.quizId,
    required super.siswaId,
    required super.score,
    required super.submittedAt,
  });

  factory AttemptModel.fromJson(Map<String, dynamic> json) {
    return AttemptModel(
      id: json['id'],
      quizId: json['quiz_id'],
      siswaId: json['siswa_id'],
      score: json['score'],
      submittedAt: json['submitted_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quiz_id': quizId,
      'siswa_id': siswaId,
      'score': score,
      'submitted_at': submittedAt,
    };
  }
}
