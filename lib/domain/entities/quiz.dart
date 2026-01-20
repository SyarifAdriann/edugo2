import 'package:equatable/equatable.dart';
import 'question.dart';

class Quiz extends Equatable {
  final int? id;
  final String title;
  final String subject;
  final int durationMinutes;
  final String? deadline;
  final int guruId;
  final String createdAt;
  final List<Question>? questions;

  const Quiz({
    this.id,
    required this.title,
    required this.subject,
    required this.durationMinutes,
    this.deadline,
    required this.guruId,
    required this.createdAt,
    this.questions,
  });

  @override
  List<Object?> get props => [id, title, subject, durationMinutes, deadline, guruId, createdAt, questions];
}