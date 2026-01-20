import 'package:equatable/equatable.dart';

class Essay extends Equatable {
  final int? id;
  final String title;
  final String? description;
  final String subject;
  final String? deadline;
  final int guruId;
  final String createdAt;

  const Essay({
    this.id,
    required this.title,
    this.description,
    required this.subject,
    this.deadline,
    required this.guruId,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, title, description, subject, deadline, guruId, createdAt];
}