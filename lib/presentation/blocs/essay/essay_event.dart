import 'package:equatable/equatable.dart';
import '../../../domain/entities/essay.dart';
import '../../../domain/entities/essay_submission.dart';

abstract class EssayEvent extends Equatable {
  const EssayEvent();
  @override
  List<Object?> get props => [];
}

class LoadEssays extends EssayEvent {
  final String? subject; // Added subject
  const LoadEssays({this.subject});
  @override
  List<Object?> get props => [subject];
}

class CreateEssayEvent extends EssayEvent {
  final Essay essay;
  const CreateEssayEvent(this.essay);
  @override
  List<Object?> get props => [essay];
}

class SubmitEssayEvent extends EssayEvent {
  final EssaySubmission submission;
  const SubmitEssayEvent(this.submission);
  @override
  List<Object?> get props => [submission];
}

class LoadSubmissions extends EssayEvent {
  final int essayId;
  const LoadSubmissions(this.essayId);
  @override
  List<Object?> get props => [essayId];
}

class GradeSubmissionEvent extends EssayEvent {
  final int submissionId;
  final double score;
  final String feedback;
  const GradeSubmissionEvent(this.submissionId, this.score, this.feedback);
  @override
  List<Object?> get props => [submissionId, score, feedback];
}