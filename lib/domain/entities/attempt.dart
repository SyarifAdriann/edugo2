import 'package:equatable/equatable.dart';

class QuizAttempt extends Equatable {
  final int? id;
  final int quizId;
  final int siswaId;
  final double score;
  final String submittedAt;

  const QuizAttempt({
    this.id,
    required this.quizId,
    required this.siswaId,
    required this.score,
    required this.submittedAt,
  });

  @override
  List<Object?> get props => [id, quizId, siswaId, score, submittedAt];
}
