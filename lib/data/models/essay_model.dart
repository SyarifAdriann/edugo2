import '../../domain/entities/essay.dart';

class EssayModel extends Essay {
  const EssayModel({
    super.id,
    required super.title,
    super.description,
    required super.subject,
    super.deadline,
    required super.guruId,
    required super.createdAt,
  });

  factory EssayModel.fromJson(Map<String, dynamic> json) {
    return EssayModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      subject: json['subject'] ?? 'General',
      deadline: json['deadline'],
      guruId: json['guru_id'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'subject': subject,
      'deadline': deadline,
      'guru_id': guruId,
      'created_at': createdAt,
    };
  }
}