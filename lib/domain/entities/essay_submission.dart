import 'package:equatable/equatable.dart';

class EssaySubmission extends Equatable {
  final int? id;
  final int essayId;
  final int siswaId;
  final String? answerText;
  final String? attachmentPath;
  final double? score;
  final String? feedback;
  final String submittedAt;
  final String? gradedAt;

  const EssaySubmission({
    this.id,
    required this.essayId,
    required this.siswaId,
    this.answerText,
    this.attachmentPath,
    this.score,
    this.feedback,
    required this.submittedAt,
    this.gradedAt,
  });

  @override
  List<Object?> get props => [
        id,
        essayId,
        siswaId,
        answerText,
        attachmentPath,
        score,
        feedback,
        submittedAt,
        gradedAt,
      ];
}
