import '../../domain/entities/question.dart';
import '../../domain/entities/quiz.dart';
import 'question_model.dart';

class QuizModel extends Quiz {
  const QuizModel({
    super.id,
    required super.title,
    required super.subject,
    required super.durationMinutes,
    super.deadline,
    required super.guruId,
    required super.createdAt,
    super.questions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'],
      title: json['title'],
      subject: json['subject'] ?? 'General',
      durationMinutes: json['duration_minutes'],
      deadline: json['deadline'],
      guruId: json['guru_id'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subject': subject,
      'duration_minutes': durationMinutes,
      'deadline': deadline,
      'guru_id': guruId,
      'created_at': createdAt,
    };
  }
  
  QuizModel copyWithQuestions(List<Question> questions) {
    return QuizModel(
      id: id,
      title: title,
      subject: subject,
      durationMinutes: durationMinutes,
      deadline: deadline,
      guruId: guruId,
      createdAt: createdAt,
      questions: questions,
    );
  }
}